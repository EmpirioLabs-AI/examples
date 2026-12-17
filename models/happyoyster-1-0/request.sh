#!/usr/bin/env bash
# HappyOyster 1.0, cURL: create a client secret
# https://empiriolabs.ai/models/happyoyster-1-0
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/realtime/client_secrets \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "happyoyster-1-0"
  }'
