from django.urls import path
from . import views

app_name = 'ai'

urlpatterns = [
    path('ai/search/', views.AISearchView.as_view(), name='search'),
    path('ai/listing-draft/', views.ListingDraftView.as_view(), name='listing_draft'),
    path('ai/matches/<int:user_id>/explain/', views.MatchExplainView.as_view(), name='match_explain'),
]
