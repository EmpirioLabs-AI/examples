#!/usr/bin/env bash
# Qwen Audio 3.0 ASR, cURL
# https://empiriolabs.ai/models/qwen-audio-3-0-asr
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/transcriptions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -F "model=qwen-audio-3-0-asr" \
  -F "file=@meeting-recording.mp3"
