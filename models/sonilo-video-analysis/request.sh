#!/usr/bin/env bash
# Sonilo Video Analysis, cURL
# https://empiriolabs.ai/models/sonilo-video-analysis
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/chat/completions \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "sonilo-video-analysis",
    "messages": [
      {"role": "user", "content": [{"type": "text", "text": "Write a brief for this video."}, {"type": "video_url", "video_url": {"url": "https://example.com/video.mp4"}}]}
    ]
  }'
