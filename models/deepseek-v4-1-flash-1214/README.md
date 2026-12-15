# DeepSeek V4.1 Flash 1214 API examples

December 14 update for autonomous coding, computer use, and parallel tool calling with 1M context, vision input, toggleable thinking, and web search.

DeepSeek V4.1 Flash 1214 serves the OpenAI-compatible Chat Completions API. Point any OpenAI SDK at `https://api.empiriolabs.ai/v1` with your EmpirioLabs API key and use the model id `deepseek-v4-1-flash-1214`.

| | |
| --- | --- |
| Model id | `deepseek-v4-1-flash-1214` |
| Provider | DeepSeek |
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
# DeepSeek V4.1 Flash 1214, cURL
# https://empiriolabs.ai/models/deepseek-v4-1-flash-1214
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "deepseek-v4-1-flash-1214",
    "messages": [
      {"role": "user", "content": "Write a haiku about the ocean."}
    ]
  }'
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""DeepSeek V4.1 Flash 1214, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/deepseek-v4-1-flash-1214
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

response = client.chat.completions.create(
    model="deepseek-v4-1-flash-1214",
    messages=[{"role": "user", "content": "Write a haiku about the ocean."}],
)
print(response.choices[0].message.content)
```

## Links

- [DeepSeek V4.1 Flash 1214 pricing and specs](https://empiriolabs.ai/models/deepseek-v4-1-flash-1214)
- [DeepSeek V4.1 Flash 1214 API reference](https://docs.empiriolabs.ai/models/deepseek-v4-1-flash-1214)
- [Try DeepSeek V4.1 Flash 1214 in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=deepseek-v4-1-flash-1214)

[All EmpirioLabs AI examples](../../README.md)
