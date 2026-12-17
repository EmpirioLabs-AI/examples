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
