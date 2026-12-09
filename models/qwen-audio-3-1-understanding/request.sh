#!/usr/bin/env bash
# Qwen Audio 3.1 Understanding, cURL
# https://empiriolabs.ai/models/qwen-audio-3-1-understanding
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen-audio-3-1-understanding",
    "messages": [
      {"role": "user", "content": "Write a haiku about the ocean."}
    ]
  }'
