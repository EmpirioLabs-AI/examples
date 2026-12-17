#!/usr/bin/env bash
# Muse Image 2, cURL: submit the job
# https://empiriolabs.ai/models/muse-image-2
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/images/generations \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "muse-image-2",
    "prompt": "Describe what you want Muse Image 2 to generate."
  }'
