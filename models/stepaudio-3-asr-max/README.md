# StepAudio 3 ASR Max API examples

Context-aware transcription for proper nouns, technical terms, dialects, and difficult audio including whispers, fast speech, and singing.

StepAudio 3 ASR Max transcribes audio through POST /v1/audio/transcriptions and returns the transcript. Upload the recording as file, or send its public URL in audio_url, with the model id stepaudio-3-asr-max. OpenAI SDKs work as-is. A request still running after about 100 seconds returns a job_id instead: poll GET /v1/jobs/{job_id} until the job completes, and its result holds the transcript. A Prefer: respond-async header asks for the job id at once.

| | |
| --- | --- |
| Model id | `stepaudio-3-asr-max` |
| Provider | StepFun |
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
# StepAudio 3 ASR Max, cURL
# https://empiriolabs.ai/models/stepaudio-3-asr-max
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=stepaudio-3-asr-max" \
  -F "file=@meeting-recording.mp3"
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""StepAudio 3 ASR Max, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/stepaudio-3-asr-max
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

with open("meeting-recording.mp3", "rb") as audio:
    transcript = client.audio.transcriptions.create(
        model="stepaudio-3-asr-max",
        file=audio,
    )
print(transcript.text)
```

## Links

- [StepAudio 3 ASR Max pricing and specs](https://empiriolabs.ai/models/stepaudio-3-asr-max)
- [StepAudio 3 ASR Max API reference](https://docs.empiriolabs.ai/models/stepaudio-3-asr-max)
- [Try StepAudio 3 ASR Max in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=stepaudio-3-asr-max)

[All EmpirioLabs AI examples](../../README.md)
