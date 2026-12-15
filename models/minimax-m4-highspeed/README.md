# MiniMax M4 Highspeed API examples

High-speed MiniMax M4 for low-latency coding and agents with 1M context, adjustable reasoning depth, image input, and built-in web search.

MiniMax M4 Highspeed serves the OpenAI-compatible Chat Completions API. Point any OpenAI SDK at `https://api.empiriolabs.ai/v1` with your EmpirioLabs API key and use the model id `minimax-m4-highspeed`.

| | |
| --- | --- |
| Model id | `minimax-m4-highspeed` |
| Provider | MiniMax |
| Category | Text Generation |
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
# MiniMax M4 Highspeed, cURL
# https://empiriolabs.ai/models/minimax-m4-highspeed
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "minimax-m4-highspeed",
    "messages": [
      {"role": "user", "content": "Write a haiku about the ocean."}
    ]
  }'
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""MiniMax M4 Highspeed, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/minimax-m4-highspeed
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

response = client.chat.completions.create(
    model="minimax-m4-highspeed",
    messages=[{"role": "user", "content": "Write a haiku about the ocean."}],
)
print(response.choices[0].message.content)
```

## Links

- [MiniMax M4 Highspeed pricing and specs](https://empiriolabs.ai/models/minimax-m4-highspeed)
- [MiniMax M4 Highspeed API reference](https://docs.empiriolabs.ai/models/minimax-m4-highspeed)
- [Try MiniMax M4 Highspeed in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=minimax-m4-highspeed)

[All EmpirioLabs AI examples](../../README.md)
