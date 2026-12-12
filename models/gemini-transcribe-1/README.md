# Gemini Transcribe 1 API examples

Speech-to-text for recordings of up to 8 hours in more than 80 languages, with speaker labels, word timestamps, custom vocabulary and smart editing.

Gemini Transcribe 1 transcribes audio through POST /v1/audio/transcriptions and returns the transcript. Upload the recording as file, or send its public URL in audio_url, with the model id gemini-transcribe-1. OpenAI SDKs work as-is. A request still running after about 100 seconds returns a job_id instead: poll GET /v1/jobs/{job_id} until the job completes, and its result holds the transcript. A Prefer: respond-async header asks for the job id at once.

| | |
| --- | --- |
| Model id | `gemini-transcribe-1` |
| Provider | Google |
| Category | Transcription |
| Endpoint | `POST /v1/audio/transcriptions` |

## Run

```bash
eval "$(python ../../login.py)"   # sign in, or: export EMPIRIOLABS_API_KEY="sk-empiriolabs-..."
bash request.sh
pip install openai && python example.py
```

## cURL

[`request.sh`](request.sh)

```bash
#!/usr/bin/env bash
# Gemini Transcribe 1, cURL
# https://empiriolabs.ai/models/gemini-transcribe-1
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=gemini-transcribe-1" \
  -F "file=@meeting-recording.mp3"
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""Gemini Transcribe 1, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/gemini-transcribe-1
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

with open("meeting-recording.mp3", "rb") as audio:
    transcript = client.audio.transcriptions.create(
        model="gemini-transcribe-1",
        file=audio,
    )
print(transcript.text)
```

## Links

- [Gemini Transcribe 1 pricing and specs](https://empiriolabs.ai/models/gemini-transcribe-1)
- [Gemini Transcribe 1 API reference](https://docs.empiriolabs.ai/models/gemini-transcribe-1)
- [Try Gemini Transcribe 1 in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=gemini-transcribe-1)

[All EmpirioLabs AI examples](../../README.md)
