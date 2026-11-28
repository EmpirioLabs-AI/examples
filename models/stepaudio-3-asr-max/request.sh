#!/usr/bin/env bash
# StepAudio 3 ASR Max, cURL
# https://empiriolabs.ai/models/stepaudio-3-asr-max
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=stepaudio-3-asr-max" \
  -F "file=@meeting-recording.mp3"
