# Seed ASR 2.0 API examples

Speech-to-text in 67 languages and Chinese dialects, with automatic language detection, speaker labels, word timestamps, hotwords and conversation context, for audio and video files of up to 5 hours.

Seed ASR 2.0 transcribes audio through POST /v1/audio/transcriptions and returns the transcript. Upload the recording as file, or send its public URL in audio_url, with the model id seed-asr-2-0. OpenAI SDKs work as-is. A request still running after about 100 seconds returns a job_id instead: poll GET /v1/jobs/{job_id} until the job completes, and its result holds the transcript. A Prefer: respond-async header asks for the job id at once.

| | |
| --- | --- |
| Model id | `seed-asr-2-0` |
| Provider | ByteDance |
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
# Seed ASR 2.0, cURL
# https://empiriolabs.ai/models/seed-asr-2-0
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=seed-asr-2-0" \
  -F "file=@meeting-recording.mp3"
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""Seed ASR 2.0, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/seed-asr-2-0
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

with open("meeting-recording.mp3", "rb") as audio:
    transcript = client.audio.transcriptions.create(
        model="seed-asr-2-0",
        file=audio,
    )
print(transcript.text)
```

## Links

- [Seed ASR 2.0 pricing and specs](https://empiriolabs.ai/models/seed-asr-2-0)
- [Seed ASR 2.0 API reference](https://docs.empiriolabs.ai/models/seed-asr-2-0)
- [Try Seed ASR 2.0 in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=seed-asr-2-0)

[All EmpirioLabs AI examples](../../README.md)
