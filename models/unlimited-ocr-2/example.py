"""Unlimited OCR 2, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/unlimited-ocr-2
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

response = client.chat.completions.create(
    model="unlimited-ocr-2",
    messages=[{"role": "user", "content": [{"type": "image_url", "image_url": {"url": "https://media.empiriolabs.ai/model-logos/baidu.png"}}]}],
)
print(response.choices[0].message.content)
