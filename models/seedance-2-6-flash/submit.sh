#!/usr/bin/env bash
# Seedance 2.6 Flash, cURL: submit the job
# https://empiriolabs.ai/models/seedance-2-6-flash
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/videos/generations \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "seedance-2-6-flash",
    "prompt": "Describe what you want Seedance 2.6 Flash to generate."
  }'
