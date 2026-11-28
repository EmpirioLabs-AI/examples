# Deepgram Nova-3 API examples

Speech-to-text transcription using the Nova-3 model with multi-language support and advanced customizable settings for production workloads.

Deepgram Nova-3 transcribes audio through POST /v1/audio/transcriptions and returns the transcript. Upload the recording as file, or send its public URL in audio_url, with the model id deepgram-nova-3. OpenAI SDKs work as-is. A request still running after about 100 seconds returns a job_id instead: poll GET /v1/jobs/{job_id} until the job completes, and its result holds the transcript. A Prefer: respond-async header asks for the job id at once.

| | |
| --- | --- |
| Model id | `deepgram-nova-3` |
| Provider | Deepgram |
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
# Deepgram Nova-3, cURL
# https://empiriolabs.ai/models/deepgram-nova-3
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=deepgram-nova-3" \
  -F "file=@meeting-recording.mp3"
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""Deepgram Nova-3, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/deepgram-nova-3
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

with open("meeting-recording.mp3", "rb") as audio:
    transcript = client.audio.transcriptions.create(
        model="deepgram-nova-3",
        file=audio,
    )
print(transcript.text)
```

## Links

- [Deepgram Nova-3 pricing and specs](https://empiriolabs.ai/models/deepgram-nova-3)
- [Deepgram Nova-3 API reference](https://docs.empiriolabs.ai/models/deepgram-nova-3)
- [Try Deepgram Nova-3 in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=deepgram-nova-3)

[All EmpirioLabs AI examples](../../README.md)
