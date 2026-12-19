#!/usr/bin/env bash
# Muse Glimmer 1.5 30B, cURL
# https://empiriolabs.ai/models/muse-glimmer-1-5-30b
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "muse-glimmer-1-5-30b",
    "messages": [
      {"role": "user", "content": "Write a haiku about the ocean."}
    ]
  }'
