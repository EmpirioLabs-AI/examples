# Sonilo Audio Ducking API examples

Mixes narration over a music bed, dipping the music under the voice automatically so dialogue stays clear without manual automation.

Sonilo Audio Ducking runs through `POST /v1/audio/generations`. The request returns a `job_id` right away; poll `GET /v1/jobs/{job_id}` until the job completes and read the output URLs from the result.

| | |
| --- | --- |
| Model id | `sonilo-audio-ducking` |
| Provider | Sonilo |
| Category | Audio Generation |
| Endpoint | `POST /v1/audio/generations` |

## Run

```bash
eval "$(python ../../login.py)"   # sign in, or: export EMPIRIOLABS_API_KEY="sk-empiriolabs-..."
bash submit.sh
JOB_ID=<the job_id submit.sh returned> bash poll.sh
pip install requests && python example.py
```

## cURL: submit the job

[`submit.sh`](submit.sh)

```bash
#!/usr/bin/env bash
# Sonilo Audio Ducking, cURL: submit the job
# https://empiriolabs.ai/models/sonilo-audio-ducking
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/generations \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "sonilo-audio-ducking",
    "voice_url": "https://example.com/voice.mp3",
    "music_url": "https://example.com/music.mp3"
  }'
```

## cURL: poll for the result

[`poll.sh`](poll.sh)

```bash
#!/usr/bin/env bash
# Sonilo Audio Ducking, cURL: poll for the result
# https://empiriolabs.ai/models/sonilo-audio-ducking
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/jobs/${JOB_ID:?Set JOB_ID to the job_id that submit.sh returned} \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY"
```

## Python

[`example.py`](example.py)

```python
"""Sonilo Audio Ducking, Python.

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install requests
https://empiriolabs.ai/models/sonilo-audio-ducking
"""

import os
import requests

response = requests.post(
    "https://api.empiriolabs.ai/v1/audio/generations",
    headers={"Authorization": f"Bearer {os.environ['EMPIRIOLABS_API_KEY']}"},
    json={
        "model": "sonilo-audio-ducking",
        "voice_url": "https://example.com/voice.mp3",
        "music_url": "https://example.com/music.mp3",
    },
)
job = response.json()

# Generation runs as an async job. Poll until it completes.
import time
while True:
    status = requests.get(
        f"https://api.empiriolabs.ai/v1/jobs/{job['job_id']}",
        headers={"Authorization": f"Bearer {os.environ['EMPIRIOLABS_API_KEY']}"},
    ).json()
    if status.get("status") in ("completed", "failed"):
        print(status)
        break
    time.sleep(5)
```

## Links

- [Sonilo Audio Ducking pricing and specs](https://empiriolabs.ai/models/sonilo-audio-ducking)
- [Sonilo Audio Ducking API reference](https://docs.empiriolabs.ai/models/sonilo-audio-ducking)
- [Try Sonilo Audio Ducking in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=sonilo-audio-ducking)

[All EmpirioLabs AI examples](../../README.md)
