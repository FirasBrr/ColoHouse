from rest_framework import serializers


class AISearchSerializer(serializers.Serializer):
    query = serializers.CharField(max_length=300, trim_whitespace=True)
