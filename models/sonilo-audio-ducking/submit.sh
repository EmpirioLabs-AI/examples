#!/usr/bin/env bash
# Sonilo Audio Ducking, cURL: submit the job
# https://empiriolabs.ai/models/sonilo-audio-ducking
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/audio/generations \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "sonilo-audio-ducking",
    "voice_url": "https://example.com/voice.mp3",
    "music_url": "https://example.com/music.mp3"
  }'
