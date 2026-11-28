"""Sonilo Proofread, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/sonilo-proofread
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

with open("meeting-recording.mp4", "rb") as audio:
    transcript = client.audio.transcriptions.create(
        model="sonilo-proofread",
        file=audio,
    )
print(transcript.text)
