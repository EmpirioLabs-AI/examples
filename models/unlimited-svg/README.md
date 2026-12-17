# Unlimited SVG API examples

Convert a JPEG, PNG or BMP image into editable SVG markup with paths, shapes and colors.

Unlimited SVG serves the OpenAI-compatible Chat Completions API. Point any OpenAI SDK at `https://api.empiriolabs.ai/v1` with your EmpirioLabs API key and use the model id `unlimited-svg`.

| | |
| --- | --- |
| Model id | `unlimited-svg` |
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
# Unlimited SVG, cURL
# https://empiriolabs.ai/models/unlimited-svg
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "unlimited-svg",
    "messages": [
      {"role": "user", "content": [{"type": "image_url", "image_url": {"url": "https://media.empiriolabs.ai/model-logos/baidu.png"}}]}
    ]
  }'
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""Unlimited SVG, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/unlimited-svg
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

response = client.chat.completions.create(
    model="unlimited-svg",
    messages=[{"role": "user", "content": [{"type": "image_url", "image_url": {"url": "https://media.empiriolabs.ai/model-logos/baidu.png"}}]}],
)
print(response.choices[0].message.content)
```

## Links

- [Unlimited SVG pricing and specs](https://empiriolabs.ai/models/unlimited-svg)
- [Unlimited SVG API reference](https://docs.empiriolabs.ai/models/unlimited-svg)
- [Try Unlimited SVG in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=unlimited-svg)

[All EmpirioLabs AI examples](../../README.md)
