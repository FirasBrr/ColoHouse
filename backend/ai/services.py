"""What the AI does in ColoHouse (Gemini), each with a fallback that works without it:
- turn a search sentence into the filters of GET /api/listings/
- explain a compatibility score in plain words (the score itself always comes from matching/engine.py)
- "Snap & Post": write a listing from its photos (the suggested rent is computed by Django, not the AI)
"""
import hashlib
import io
import json
import re
import statistics

from django.core.cache import cache
from django.utils import timezone
from PIL import Image

from accounts.models import City, RoomType
from housing.models import HousingListing, ListingStatus
from housing.serializers import ListingSearchSerializer
from .gemini import GeminiUnavailable, generate_json

LANGUAGE_NAMES = {'en': 'English', 'fr': 'French', 'ar': 'Arabic'}
SEARCH_FIELDS = ['q', 'city', 'room_type', 'min_rent', 'max_rent', 'available_by', 'ordering']
EXPLANATION_CACHE_SECONDS = 7 * 24 * 3600
MAX_EXPLANATION_LENGTH = 600


# ---------------- Search sentence -> filters ----------------

SEARCH_SCHEMA = {
    'type': 'OBJECT',
    'properties': {
        'city': {'type': 'INTEGER', 'nullable': True},
        'room_type': {'type': 'STRING', 'enum': ['private', 'shared', 'studio'], 'nullable': True},
        'min_rent': {'type': 'INTEGER', 'nullable': True},
        'max_rent': {'type': 'INTEGER', 'nullable': True},
        'available_by': {'type': 'STRING', 'nullable': True},
        'ordering': {'type': 'STRING', 'enum': ['newest', 'rent', '-rent']},
        'q': {'type': 'STRING'},
    },
    'required': ['city', 'room_type', 'min_rent', 'max_rent', 'available_by', 'ordering', 'q'],
}

SEARCH_PROMPT = """You turn a student's housing search into search filters for a housing app in Tunisia.
The search can be written in English, French, Arabic or Tunisian dialect.
Today is {today}.

Known cities (id: name, region):
{cities}

Rules:
- city: the id of the known city the student asks for, or null. Never invent an id.
- room_type: "private" (private room), "shared" (shared room), "studio", or null.
- min_rent / max_rent: monthly rent in TND as whole numbers, or null ("under 400" -> max_rent 400).
- available_by: the latest date (YYYY-MM-DD) the room must be free, or null
  ("for January" -> the last day of the next January).
- ordering: "rent" if they want the cheapest, "-rent" for the most expensive, otherwise "newest".
- q: a specific feature that must appear in the listing text (e.g. "balcony", "furnished"), or "".
  Do not repeat the city, the room type or the price in q.

Search: {query}"""

ROOM_TYPE_WORDS = {
    'private': ['private', 'privée', 'privee', 'individuelle', 'خاصة', 'فردية'],
    'shared': ['shared', 'partagée', 'partagee', 'colocation', 'مشتركة'],
    'studio': ['studio', 'ستوديو', 'استوديو'],
}


def clean_filters(raw):
    """Keeps only the filters that GET /api/listings/ accepts (the AI can be wrong)."""
    data = {key: raw[key] for key in SEARCH_FIELDS if raw.get(key) not in (None, '')}
    if 'city' in data and not City.objects.filter(pk=data['city']).exists():
        del data['city']
    for _ in range(len(data) + 1):
        serializer = ListingSearchSerializer(data=data)
        if serializer.is_valid():
            break
        for key in serializer.errors:
            data.pop(key, None)
    return data


def simple_filters(query):
    """Fallback without the AI: a known city name, a room type keyword and an amount in the sentence."""
    text = query.lower()
    filters = {}
    for city in City.objects.all():
        if city.name and city.name.lower() in text:
            filters['city'] = city.pk
            break
    for room_type, words in ROOM_TYPE_WORDS.items():
        if any(word in text for word in words):
            filters['room_type'] = room_type
            break
    amounts = [int(number) for number in re.findall(r'\d{2,5}', text) if 50 <= int(number) <= 10000]
    if amounts:
        filters['max_rent'] = amounts[0]
    if not filters:
        filters['q'] = query[:100]
    return clean_filters(filters)


def search_filters(query):
    """{'filters': {...}, 'source': 'ai' | 'fallback'} for a search sentence."""
    cities = '\n'.join(
        f'{city.pk}: {city.name}' + (f', {city.region}' if city.region else '') for city in City.objects.all()
    )
    prompt = SEARCH_PROMPT.format(today=timezone.localdate().isoformat(), cities=cities, query=query)
    try:
        return {'filters': clean_filters(generate_json(prompt, SEARCH_SCHEMA)), 'source': 'ai'}
    except GeminiUnavailable:
        return {'filters': simple_filters(query), 'source': 'fallback'}


# ---------------- Match explanation ----------------

EXPLAIN_SCHEMA = {
    'type': 'OBJECT',
    'properties': {'explanation': {'type': 'STRING'}},
    'required': ['explanation'],
}

EXPLAIN_PROMPT = """You explain a roommate compatibility score to a student in a housing app.
Write in {language}: 2 or 3 short, friendly sentences, speaking to the student ("you").
Use ONLY the data below. The score is {score}/100: never change or recompute it.
Mention the strongest points and, if there is one, the main difference to talk about before moving in.
No names, no emojis, no markdown.

Meaning of the data: points/max = how well a criterion matches; known=false means one of the two
did not fill it in. budget = monthly budget in TND, sleep_schedule = early/normal/late,
cleanliness and noise_tolerance = 1 (low) to 5 (high), smoking = true if smoker,
distance = km between your cities. "you" is the student reading, "them" the other person.
Failed requirements (if any): {reasons}

Data: {breakdown}"""


def explain_match(match, reasons, language):
    """{'explanation': '...', 'source': 'ai' | 'fallback'}. Only numbers are sent to the AI, no personal data."""
    payload = {'score': match['score'], 'breakdown': match['breakdown'], 'reasons': reasons, 'language': language}
    key = 'ai-explain:' + hashlib.sha256(json.dumps(payload, sort_keys=True, default=str).encode()).hexdigest()
    cached = cache.get(key)
    if cached:
        return {'explanation': cached, 'source': 'ai'}

    prompt = EXPLAIN_PROMPT.format(
        language=LANGUAGE_NAMES.get(language, 'English'),
        score=match['score'],
        reasons=', '.join(reasons) or 'none',
        breakdown=json.dumps(match['breakdown'], default=str),
    )
    try:
        text = str(generate_json(prompt, EXPLAIN_SCHEMA)['explanation']).strip()[:MAX_EXPLANATION_LENGTH]
    except (GeminiUnavailable, KeyError, TypeError):
        text = ''
    if not text:
        # Same sentence as the matching engine (template in the user's language)
        return {'explanation': match['explanation'], 'source': 'fallback'}
    cache.set(key, text, EXPLANATION_CACHE_SECONDS)
    return {'explanation': text, 'source': 'ai'}


# ---------------- Snap & Post: listing draft from photos ----------------

MAX_IMAGE_SIDE = 1024   # photos are shrunk before being sent: faster, and far below Gemini's size limit
MAX_AMENITIES = 8

DRAFT_SCHEMA = {
    'type': 'OBJECT',
    'properties': {
        'is_room': {'type': 'BOOLEAN'},
        'room_type': {'type': 'STRING', 'enum': ['private', 'shared', 'studio']},
        'title': {'type': 'STRING'},
        'description': {'type': 'STRING'},
        'amenities': {'type': 'ARRAY', 'items': {'type': 'STRING'}},
    },
    'required': ['is_room', 'room_type', 'title', 'description', 'amenities'],
}

DRAFT_PROMPT = """You help a host in Tunisia publish a room for students on a housing app.
Look at the {count} photo(s) of the place and write the listing in {language}.

Rules:
- Describe only what you can see. Never invent the location, the price, the distance to a university,
  or anything that is not visible in the photos.
- title: short and attractive, at most 60 characters (e.g. "Bright private room with a desk").
- description: 3 to 5 friendly sentences for students about the space, the light, the furniture and the atmosphere.
- amenities: up to 8 short labels of what is visible (e.g. bed, desk, wardrobe, big window, balcony, kitchen,
  sofa, air conditioning), written in {language}.
- room_type: "studio" if the bed and a kitchen are in the same independent space, "shared" if there are
  several beds, otherwise "private".
- is_room: false if the photos do not show the inside of a home (e.g. a building from outside, a person, a document)."""


def prepare_photo(photo):
    """JPEG bytes of the photo, at most MAX_IMAGE_SIDE pixels wide or high."""
    photo.seek(0)
    image = Image.open(photo)
    image = image.convert('RGB')
    image.thumbnail((MAX_IMAGE_SIDE, MAX_IMAGE_SIDE))
    buffer = io.BytesIO()
    image.save(buffer, format='JPEG', quality=80)
    return buffer.getvalue()


def suggested_rent(room_type, city):
    """Median rent of the similar active listings (same room type, in the city when there are enough).
    Computed by Django from real listings: the AI never sets a price. Returns (rent or None, how many listings)."""
    listings = HousingListing.objects.filter(status=ListingStatus.ACTIVE, owner__is_active=True)
    if room_type:
        listings = listings.filter(room_type=room_type)
    if city is not None and listings.filter(city=city).count() >= 2:
        listings = listings.filter(city=city)
    rents = list(listings.values_list('rent', flat=True))
    if not rents:
        return None, 0
    return int(round(statistics.median(rents) / 10) * 10), len(rents)


def clean_draft(raw):
    """Keeps the AI's answer within the limits of a listing (it can be wrong or too long)."""
    room_type = raw.get('room_type')
    amenities = [str(item).strip()[:40] for item in raw.get('amenities') or [] if str(item).strip()]
    return {
        'is_room': bool(raw.get('is_room', True)),
        'room_type': room_type if room_type in RoomType.values else None,
        'title': str(raw.get('title') or '').strip()[:120],
        'description': str(raw.get('description') or '').strip()[:3000],
        'amenities': amenities[:MAX_AMENITIES],
    }


def listing_draft(photos, city, language):
    """A listing written by Gemini from its photos, with a suggested rent from similar listings.
    {'source': 'ai' | 'fallback', ...}: without the AI, only the rent suggestion is filled in."""
    prompt = DRAFT_PROMPT.format(count=len(photos), language=LANGUAGE_NAMES.get(language, 'English'))
    try:
        images = [('image/jpeg', prepare_photo(photo)) for photo in photos]
        draft = clean_draft(generate_json(prompt, DRAFT_SCHEMA, images=images))
        source = 'ai'
    except (GeminiUnavailable, OSError):
        draft = {'is_room': True, 'room_type': None, 'title': '', 'description': '', 'amenities': []}
        source = 'fallback'
    if not draft['is_room']:
        # Not the inside of a home: nothing to publish from these photos
        draft.update(title='', description='', amenities=[], room_type=None)
    rent, count = suggested_rent(draft['room_type'], city) if draft['is_room'] else (None, 0)
    return {**draft, 'suggested_rent': rent, 'similar_listings': count, 'source': source}
