#!/usr/bin/env bash
# Whisper Large v3 Turbo, cURL
# https://empiriolabs.ai/models/whisper-large-v3-turbo
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=whisper-large-v3-turbo" \
  -F "file=@meeting-recording.mp3"
