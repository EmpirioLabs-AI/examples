#!/usr/bin/env bash
# Pixverse Lip Sync, cURL: submit the job
# https://empiriolabs.ai/models/pixverse-lipsync
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/videos/generations \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "pixverse-lipsync",
    "lip_sync_tts_content": "Welcome to EmpirioLabs. Your build just finished.",
    "video": "https://example.com/video.mp4"
  }'
