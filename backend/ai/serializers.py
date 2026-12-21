from django.utils.translation import gettext_lazy as _
from rest_framework import serializers

from accounts.models import City
from housing.serializers import MAX_PHOTO_SIZE


class AISearchSerializer(serializers.Serializer):
    query = serializers.CharField(max_length=300, trim_whitespace=True)


class ListingDraftSerializer(serializers.Serializer):
    """Multipart: 1 to 4 photos (field "photos", repeated) and optionally the city, for the rent suggestion."""
    photos = serializers.ListField(child=serializers.ImageField(), min_length=1, max_length=4)
    city = serializers.PrimaryKeyRelatedField(queryset=City.objects.all(), required=False, allow_null=True)

    def validate_photos(self, photos):
        for photo in photos:
            if photo.size > MAX_PHOTO_SIZE:
                raise serializers.ValidationError(_('The photo must be smaller than 5 MB.'))
        return photos
