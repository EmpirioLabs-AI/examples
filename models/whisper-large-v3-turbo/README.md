# Whisper Large v3 Turbo API examples

Controlled Whisper Large v3 Turbo transcription with multilingual ASR, translation, VAD, timestamps, subtitles, hotwords, and decoder controls.

Whisper Large v3 Turbo transcribes audio through POST /v1/audio/transcriptions and returns the transcript. Upload the recording as file, or send its public URL in audio_url, with the model id whisper-large-v3-turbo. OpenAI SDKs work as-is. A request still running after about 100 seconds returns a job_id instead: poll GET /v1/jobs/{job_id} until the job completes, and its result holds the transcript. A Prefer: respond-async header asks for the job id at once.

| | |
| --- | --- |
| Model id | `whisper-large-v3-turbo` |
| Provider | OpenAI |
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
# Whisper Large v3 Turbo, cURL
# https://empiriolabs.ai/models/whisper-large-v3-turbo
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=whisper-large-v3-turbo" \
  -F "file=@meeting-recording.mp3"
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""Whisper Large v3 Turbo, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/whisper-large-v3-turbo
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

with open("meeting-recording.mp3", "rb") as audio:
    transcript = client.audio.transcriptions.create(
        model="whisper-large-v3-turbo",
        file=audio,
    )
print(transcript.text)
```

## Links

- [Whisper Large v3 Turbo pricing and specs](https://empiriolabs.ai/models/whisper-large-v3-turbo)
- [Whisper Large v3 Turbo API reference](https://docs.empiriolabs.ai/models/whisper-large-v3-turbo)
- [Try Whisper Large v3 Turbo in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=whisper-large-v3-turbo)

[All EmpirioLabs AI examples](../../README.md)
