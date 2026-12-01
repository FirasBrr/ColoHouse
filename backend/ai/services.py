"""What the AI does in ColoHouse (Gemini), each with a fallback that works without it:
- turn a search sentence into the filters of GET /api/listings/
- explain a compatibility score in plain words (the score itself always comes from matching/engine.py)
"""
import hashlib
import json
import re

from django.core.cache import cache
from django.utils import timezone

from accounts.models import City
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
