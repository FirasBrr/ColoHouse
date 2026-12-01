from unittest.mock import patch

from django.core.cache import cache
from django.test import TestCase, override_settings
from django.urls import reverse
from rest_framework.test import APIClient

from accounts.models import City, RoommateProfile, User
from matching.engine import compute_match
from .gemini import GeminiUnavailable, generate_json

SAME = dict(budget=500, sleep_schedule='normal', cleanliness=4, noise_tolerance=3, smoker=False, accepts_smokers=True)


def make_profile(email, city, looking=True, **prefs):
    user = User.objects.create_user(email, 'StrongPass123!', first_name=email.split('@')[0].title(), last_name='Test', city=city)
    return RoommateProfile.objects.create(user=user, looking_for_room=looking, **prefs)


class AISearchTests(TestCase):
    def setUp(self):
        cache.clear()
        self.tunis = City.objects.create(name='Tunis', latitude=36.8065, longitude=10.1815)
        self.sousse = City.objects.create(name='Sousse', latitude=35.8256, longitude=10.6360)
        self.user = User.objects.create_user('student@colohouse.com', 'StrongPass123!')
        self.client = APIClient()
        self.client.force_authenticate(user=self.user)
        self.url = reverse('ai:search')

    @patch('ai.services.generate_json')
    def test_ai_filters(self, gemini):
        gemini.return_value = {
            'city': self.sousse.pk, 'room_type': 'private', 'min_rent': None, 'max_rent': 400,
            'available_by': '2027-01-31', 'ordering': 'rent', 'q': '',
        }
        response = self.client.post(self.url, {'query': 'cheapest private room in Sousse under 400 for January'})
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.data['source'], 'ai')
        self.assertEqual(response.data['filters'], {
            'city': self.sousse.pk, 'room_type': 'private', 'max_rent': 400,
            'available_by': '2027-01-31', 'ordering': 'rent',
        })
        # The prompt lists the known cities so the AI can only pick a real id
        self.assertIn(f'{self.sousse.pk}: Sousse', gemini.call_args.args[0])

    @patch('ai.services.generate_json')
    def test_wrong_ai_values_are_dropped(self, gemini):
        gemini.return_value = {
            'city': 9999, 'room_type': 'castle', 'min_rent': 500, 'max_rent': 300,
            'available_by': 'next week', 'ordering': 'newest', 'q': 'balcony',
        }
        response = self.client.post(self.url, {'query': 'something'})
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.data['filters'], {'max_rent': 300, 'ordering': 'newest', 'q': 'balcony'})

    @patch('ai.services.generate_json', side_effect=GeminiUnavailable('down'))
    def test_fallback_without_ai(self, gemini):
        response = self.client.post(self.url, {'query': 'studio à Sousse moins de 450 dinars'})
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.data['source'], 'fallback')
        self.assertEqual(response.data['filters'], {'city': self.sousse.pk, 'room_type': 'studio', 'max_rent': 450})

    @patch('ai.services.generate_json', side_effect=GeminiUnavailable('down'))
    def test_fallback_keeps_the_text_when_nothing_is_recognized(self, gemini):
        response = self.client.post(self.url, {'query': 'near the beach'})
        self.assertEqual(response.data['filters'], {'q': 'near the beach'})

    def test_query_is_required(self):
        response = self.client.post(self.url, {'query': '  '})
        self.assertEqual(response.status_code, 400)

    def test_login_required(self):
        response = APIClient().post(self.url, {'query': 'room'})
        self.assertEqual(response.status_code, 401)


class MatchExplainTests(TestCase):
    def setUp(self):
        cache.clear()
        tunis = City.objects.create(name='Tunis', latitude=36.8065, longitude=10.1815)
        self.me = make_profile('student@colohouse.com', tunis, **SAME)
        self.other = make_profile('other@colohouse.com', tunis, **{**SAME, 'sleep_schedule': 'late'})
        self.client = APIClient()
        self.client.force_authenticate(user=self.me.user)
        self.url = reverse('ai:match_explain', args=[self.other.user.pk])

    @patch('ai.services.generate_json')
    def test_ai_explanation_keeps_the_engine_score(self, gemini):
        gemini.return_value = {'explanation': 'You share the same budget and habits.'}
        response = self.client.get(self.url)
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.data['source'], 'ai')
        self.assertEqual(response.data['explanation'], 'You share the same budget and habits.')
        self.assertEqual(response.data['score'], compute_match(self.me, self.other)['score'])

    @patch('ai.services.generate_json')
    def test_no_personal_data_is_sent(self, gemini):
        gemini.return_value = {'explanation': 'Good match.'}
        self.client.get(self.url)
        prompt = gemini.call_args.args[0]
        for private in ('other@colohouse.com', 'Other', 'student@colohouse.com', 'Student'):
            self.assertNotIn(private, prompt)

    @patch('ai.services.generate_json')
    def test_explanation_is_cached(self, gemini):
        gemini.return_value = {'explanation': 'Good match.'}
        self.client.get(self.url)
        self.client.get(self.url)
        self.assertEqual(gemini.call_count, 1)

    @patch('ai.services.generate_json')
    def test_written_in_the_app_language(self, gemini):
        gemini.return_value = {'explanation': 'Bonne entente.'}
        self.client.get(self.url, HTTP_ACCEPT_LANGUAGE='fr')
        self.assertIn('Write in French', gemini.call_args.args[0])

    @patch('ai.services.generate_json', side_effect=GeminiUnavailable('down'))
    def test_fallback_is_the_engine_sentence(self, gemini):
        response = self.client.get(self.url, HTTP_ACCEPT_LANGUAGE='fr')
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.data['source'], 'fallback')
        self.assertEqual(response.data['explanation'], compute_match(self.me, self.other, 'fr')['explanation'])

    def test_same_privacy_as_match_detail(self):
        hidden = make_profile('hidden@colohouse.com', None, looking=False, **SAME)
        response = self.client.get(reverse('ai:match_explain', args=[hidden.user.pk]))
        self.assertEqual(response.status_code, 404)


class GeminiClientTests(TestCase):
    @override_settings(GEMINI_API_KEY='')
    def test_no_key_means_unavailable(self):
        with self.assertRaises(GeminiUnavailable):
            generate_json('hello', {'type': 'OBJECT'})
