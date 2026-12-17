# Unlimited OCR 2 API examples

Extract text, tables and reading order from images and PDFs. Each block includes its page coordinates.

Unlimited OCR 2 serves the OpenAI-compatible Chat Completions API. Point any OpenAI SDK at `https://api.empiriolabs.ai/v1` with your EmpirioLabs API key and use the model id `unlimited-ocr-2`.

| | |
| --- | --- |
| Model id | `unlimited-ocr-2` |
| Provider | Baidu |
| Category | Document OCR |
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
# Unlimited OCR 2, cURL
# https://empiriolabs.ai/models/unlimited-ocr-2
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "unlimited-ocr-2",
    "messages": [
      {"role": "user", "content": [{"type": "image_url", "image_url": {"url": "https://media.empiriolabs.ai/model-logos/baidu.png"}}]}
    ]
  }'
```

## Python (OpenAI SDK)

[`example.py`](example.py)

```python
"""Unlimited OCR 2, Python (OpenAI SDK).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install openai
https://empiriolabs.ai/models/unlimited-ocr-2
"""

import os
from openai import OpenAI

client = OpenAI(
    base_url="https://api.empiriolabs.ai/v1",
    api_key=os.environ["EMPIRIOLABS_API_KEY"],
)

response = client.chat.completions.create(
    model="unlimited-ocr-2",
    messages=[{"role": "user", "content": [{"type": "image_url", "image_url": {"url": "https://media.empiriolabs.ai/model-logos/baidu.png"}}]}],
)
print(response.choices[0].message.content)
```

## Links

- [Unlimited OCR 2 pricing and specs](https://empiriolabs.ai/models/unlimited-ocr-2)
- [Unlimited OCR 2 API reference](https://docs.empiriolabs.ai/models/unlimited-ocr-2)
- [Try Unlimited OCR 2 in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=unlimited-ocr-2)

[All EmpirioLabs AI examples](../../README.md)
