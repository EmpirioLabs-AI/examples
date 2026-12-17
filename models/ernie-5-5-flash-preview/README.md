# ERNIE 5.5 Flash Preview API examples

Analyze long documents, call functions and return structured JSON with a choice of three reasoning levels.

ERNIE 5.5 Flash Preview serves the OpenAI-compatible Chat Completions API. Point any OpenAI SDK at `https://api.empiriolabs.ai/v1` with your EmpirioLabs API key and use the model id `ernie-5-5-flash-preview`.

| | |
| --- | --- |
| Model id | `ernie-5-5-flash-preview` |
| Provider | Baidu |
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
# ERNIE 5.5 Flash Preview, cURL
# https://empiriolabs.ai/models/ernie-5-5-flash-preview
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "ernie-5-5-flash-preview",
    "messages": [
      {"role": "user", "content": "Write a haiku about the ocean."}
    ]
  }'
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""ERNIE 5.5 Flash Preview, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/ernie-5-5-flash-preview
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

response = client.chat.completions.create(
    model="ernie-5-5-flash-preview",
    messages=[{"role": "user", "content": "Write a haiku about the ocean."}],
)
print(response.choices[0].message.content)
```

## Links

- [ERNIE 5.5 Flash Preview pricing and specs](https://empiriolabs.ai/models/ernie-5-5-flash-preview)
- [ERNIE 5.5 Flash Preview API reference](https://docs.empiriolabs.ai/models/ernie-5-5-flash-preview)
- [Try ERNIE 5.5 Flash Preview in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=ernie-5-5-flash-preview)

[All EmpirioLabs AI examples](../../README.md)
