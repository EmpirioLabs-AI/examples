# Sonilo Proofread API examples

Transcribes a video and translates the script into 24 languages, returning editable subtitle tracks you can correct before dubbing.

Sonilo Proofread transcribes video through POST /v1/audio/transcriptions and returns the transcript. Upload the video as file, or send its public URL in video_url, with the model id sonilo-proofread. OpenAI SDKs work as-is. A request still running after about 100 seconds returns a job_id instead: poll GET /v1/jobs/{job_id} until the job completes, and its result holds the transcript. A Prefer: respond-async header asks for the job id at once.

| | |
| --- | --- |
| Model id | `sonilo-proofread` |
| Provider | Sonilo |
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
# Sonilo Proofread, cURL
# https://empiriolabs.ai/models/sonilo-proofread
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=sonilo-proofread" \
  -F "file=@meeting-recording.mp4"
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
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
```

## Links

- [Sonilo Proofread pricing and specs](https://empiriolabs.ai/models/sonilo-proofread)
- [Sonilo Proofread API reference](https://docs.empiriolabs.ai/models/sonilo-proofread)
- [Try Sonilo Proofread in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=sonilo-proofread)

[All EmpirioLabs AI examples](../../README.md)
