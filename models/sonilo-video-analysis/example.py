"""Sonilo Video Analysis, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/sonilo-video-analysis
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

response = client.chat.completions.create(
    model="sonilo-video-analysis",
    messages=[{"role": "user", "content": [{"type": "text", "text": "Write a brief for this video."}, {"type": "video_url", "video_url": {"url": "https://example.com/video.mp4"}}]}],
)
print(response.choices[0].message.content)
