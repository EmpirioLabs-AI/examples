#!/usr/bin/env bash
# Deepgram Nova-3, cURL
# https://empiriolabs.ai/models/deepgram-nova-3
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=deepgram-nova-3" \
  -F "file=@meeting-recording.mp3"
