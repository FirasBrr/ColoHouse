import base64
import json
import logging

import requests
from django.conf import settings

logger = logging.getLogger(__name__)

API_URL = 'https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent'
TIMEOUT = 15
TIMEOUT_WITH_IMAGES = 40   # Gemini needs a few more seconds to look at photos


class GeminiUnavailable(Exception):
    """No key, network error, quota reached or an answer that isn't the expected JSON."""


def generate_json(prompt, schema, images=()):
    """Sends the prompt to Gemini and returns its answer as a dict, shaped by the JSON `schema`.
    `images`: (mime type, bytes) pairs sent with the prompt (Gemini also understands photos)."""
    if not settings.GEMINI_API_KEY:
        raise GeminiUnavailable('GEMINI_API_KEY is not set')

    model = settings.GEMINI_MODEL
    config = {
        'responseMimeType': 'application/json',
        'responseSchema': schema,
        'temperature': 0.2,
    }
    # 2.5 models "think" before answering by default: slower, and useless for these short tasks
    if '2.5' in model:
        config['thinkingConfig'] = {'thinkingBudget': 0}
    parts = [{'text': prompt}] + [
        {'inline_data': {'mime_type': mime, 'data': base64.b64encode(data).decode()}} for mime, data in images
    ]
    body = {'contents': [{'role': 'user', 'parts': parts}], 'generationConfig': config}

    try:
        response = requests.post(
            API_URL.format(model=model),
            headers={'x-goog-api-key': settings.GEMINI_API_KEY},
            json=body,
            timeout=TIMEOUT_WITH_IMAGES if images else TIMEOUT,
        )
        response.raise_for_status()
        text = response.json()['candidates'][0]['content']['parts'][0]['text']
        return json.loads(text)
    except requests.RequestException as error:
        # The key is in a header, so it never shows up in this message
        logger.warning('Gemini request failed: %s', error)
        raise GeminiUnavailable(str(error)) from error
    except (KeyError, IndexError, TypeError, ValueError) as error:
        logger.warning('Unexpected Gemini answer: %s', error)
        raise GeminiUnavailable('unexpected answer') from error
