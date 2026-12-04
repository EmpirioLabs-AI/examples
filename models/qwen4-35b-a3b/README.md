# Qwen4 35B-A3B API examples

Qwen4 35B-A3B is a mixture-of-experts model with about 3B active parameters, for fast reasoning, coding, tool use, and text, image, and video understanding on a 1M-token context.

Qwen4 35B-A3B serves the OpenAI-compatible Chat Completions API. Point any OpenAI SDK at `https://api.empiriolabs.ai/v1` with your EmpirioLabs API key and use the model id `qwen4-35b-a3b`.

| | |
| --- | --- |
| Model id | `qwen4-35b-a3b` |
| Provider | Alibaba Cloud |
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
# Qwen4 35B-A3B, cURL
# https://empiriolabs.ai/models/qwen4-35b-a3b
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen4-35b-a3b",
    "messages": [
      {"role": "user", "content": "Write a haiku about the ocean."}
    ]
  }'
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""Qwen4 35B-A3B, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/qwen4-35b-a3b
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

response = client.chat.completions.create(
    model="qwen4-35b-a3b",
    messages=[{"role": "user", "content": "Write a haiku about the ocean."}],
)
print(response.choices[0].message.content)
```

## Links

- [Qwen4 35B-A3B pricing and specs](https://empiriolabs.ai/models/qwen4-35b-a3b)
- [Qwen4 35B-A3B API reference](https://docs.empiriolabs.ai/models/qwen4-35b-a3b)
- [Try Qwen4 35B-A3B in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=qwen4-35b-a3b)

[All EmpirioLabs AI examples](../../README.md)
