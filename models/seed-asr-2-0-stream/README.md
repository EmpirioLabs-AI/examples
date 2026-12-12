# Seed ASR 2.0 Stream API examples

Live WebSocket transcription in 67 languages, streaming Chinese and English word by word and other languages in passages, billed per hour.

Seed ASR 2.0 Stream transcribes a live audio stream over a WebSocket at `wss://api.empiriolabs.ai/v1/realtime?model=seed-asr-2-0-stream`, not over the HTTP endpoints. Connect with the model id `seed-asr-2-0-stream` and send your EmpirioLabs API key as an `Authorization: Bearer` header on the handshake. Append base64 16-bit PCM audio and read transcript events back while the speaker is still talking. A browser cannot set headers on a WebSocket, so open this connection from your server and relay audio to the browser over your own socket.

| | |
| --- | --- |
| Model id | `seed-asr-2-0-stream` |
| Provider | ByteDance |
| Category | Transcription |
| Endpoint | `WEBSOCKET /v1/realtime` |

## Run

```bash
eval "$(python ../../login.py)"   # sign in, or: export EMPIRIOLABS_API_KEY="sk-empiriolabs-..."
pip install websockets && python realtime.py
```

## Python (websockets)

[`realtime.py`](realtime.py)

```python
"""Seed ASR 2.0 Stream, Python (websockets).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install websockets
https://empiriolabs.ai/models/seed-asr-2-0-stream
"""

import asyncio, base64, json, os, websockets

URL = "wss://api.empiriolabs.ai/v1/realtime?model=seed-asr-2-0-stream"


async def send_audio(ws):
    # read_microphone_chunks() is your audio source: an async iterator of
    # small chunks of 16-bit mono PCM at 16 kHz.
    async for chunk in read_microphone_chunks():
        await ws.send(json.dumps({
            "type": "input_audio_buffer.append",
            "audio": base64.b64encode(chunk).decode(),
        }))
    # Two seconds of silence after the last words, so voice detection ends the last turn.
    for _ in range(20):
        await ws.send(json.dumps({
            "type": "input_audio_buffer.append",
            "audio": base64.b64encode(bytes(3200)).decode(),
        }))


async def main():
    async with websockets.connect(
        URL,
        additional_headers=[("Authorization", f"Bearer {os.environ['EMPIRIOLABS_API_KEY']}")],
        max_size=None,
    ) as ws:
        sender = asyncio.create_task(send_audio(ws))
        while True:
            try:
                event = json.loads(await asyncio.wait_for(ws.recv(), 10))
            except asyncio.TimeoutError:
                if sender.done():
                    break  # the audio has ended and its last turn is in
                continue
            if event["type"] == "conversation.item.input_audio_transcription.delta":
                ...  # words while the speaker is still talking
            elif event["type"] == "conversation.item.input_audio_transcription.completed":
                print(event["transcript"])  # one finished turn

asyncio.run(main())
```

## Links

- [Seed ASR 2.0 Stream pricing and specs](https://empiriolabs.ai/models/seed-asr-2-0-stream)
- [Seed ASR 2.0 Stream API reference](https://docs.empiriolabs.ai/models/seed-asr-2-0-stream)

[All EmpirioLabs AI examples](../../README.md)
