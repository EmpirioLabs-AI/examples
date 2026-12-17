#!/usr/bin/env bash
# Kling 4.5 Preview, cURL: submit the job
# https://empiriolabs.ai/models/kling-4-5-preview
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/videos/generations \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "kling-4-5-preview",
    "prompt": "Describe what you want Kling 4.5 Preview to generate."
  }'
