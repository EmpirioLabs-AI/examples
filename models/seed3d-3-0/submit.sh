#!/usr/bin/env bash
# Seed3D 3.0, cURL: submit the job
# https://empiriolabs.ai/models/seed3d-3-0
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/3d/generations \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "seed3d-3-0",
    "prompt": "Describe what you want Seed3D 3.0 to generate."
  }'
