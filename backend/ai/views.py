from django.utils.translation import get_language
from rest_framework import generics, permissions
from rest_framework.parsers import FormParser, MultiPartParser
from rest_framework.response import Response
from rest_framework.throttling import ScopedRateThrottle

from matching.views import match_with
from .serializers import AISearchSerializer, ListingDraftSerializer
from .services import LANGUAGE_NAMES, explain_match, listing_draft, search_filters


def request_language():
    """'en' | 'fr' | 'ar' from the Accept-Language header (LocaleMiddleware)."""
    code = (get_language() or 'en')[:2]
    return code if code in LANGUAGE_NAMES else 'en'


class AISearchView(generics.GenericAPIView):
    """POST {"query": "private room in Sousse under 400"} -> the filters of GET /api/listings/."""
    serializer_class = AISearchSerializer
    permission_classes = [permissions.IsAuthenticated]
    throttle_classes = [ScopedRateThrottle]
    throttle_scope = 'ai'

    def post(self, request):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        return Response(search_filters(serializer.validated_data['query']))


class MatchExplainView(generics.GenericAPIView):
    """Explanation of the compatibility with one person, written by the AI (score unchanged)."""
    permission_classes = [permissions.IsAuthenticated]
    throttle_classes = [ScopedRateThrottle]
    throttle_scope = 'ai'

    def get(self, request, user_id):
        language = request_language()
        _, match, reasons = match_with(request, user_id, language)
        return Response({'score': match['score'], **explain_match(match, reasons, language)})


class ListingDraftView(generics.GenericAPIView):
    """Snap & Post: POST the photos of a room (multipart) -> title, description, room type and
    amenities written by Gemini, plus a rent suggested from similar listings. The host checks and publishes."""
    serializer_class = ListingDraftSerializer
    permission_classes = [permissions.IsAuthenticated]
    parser_classes = [MultiPartParser, FormParser]
    throttle_classes = [ScopedRateThrottle]
    throttle_scope = 'ai'

    def post(self, request):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        data = serializer.validated_data
        return Response(listing_draft(data['photos'], data.get('city'), request_language()))
