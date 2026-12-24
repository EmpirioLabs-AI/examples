# Sonilo Video Analysis API examples

Reads a video and writes a timed creative brief, with a prompt per scene for music and sound design, ready to drive a later generation.

Sonilo Video Analysis serves the OpenAI-compatible Chat Completions API. Point any OpenAI SDK at `https://api.empiriolabs.ai/v1` with your EmpirioLabs API key and use the model id `sonilo-video-analysis`.

| | |
| --- | --- |
| Model id | `sonilo-video-analysis` |
| Provider | Sonilo |
| Category | Video Generation |
| Endpoint | `POST /v1/chat/completions` |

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
# Sonilo Video Analysis, cURL
# https://empiriolabs.ai/models/sonilo-video-analysis
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "sonilo-video-analysis",
    "messages": [
      {"role": "user", "content": [{"type": "text", "text": "Write a brief for this video."}, {"type": "video_url", "video_url": {"url": "https://example.com/video.mp4"}}]}
    ]
  }'
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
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
```

## Links

- [Sonilo Video Analysis pricing and specs](https://empiriolabs.ai/models/sonilo-video-analysis)
- [Sonilo Video Analysis API reference](https://docs.empiriolabs.ai/models/sonilo-video-analysis)
- [Try Sonilo Video Analysis in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=sonilo-video-analysis)

[All EmpirioLabs AI examples](../../README.md)
