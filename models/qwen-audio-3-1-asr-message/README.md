# Qwen Audio 3.1 ASR Message API examples

Transcription tuned for voice messages and voice input over a socket, returning each utterance as one complete transcript when the speaker pauses.

Qwen Audio 3.1 ASR Message transcribes a live audio stream over a WebSocket at `wss://api.empiriolabs.ai/v1/realtime?model=qwen-audio-3-1-asr-message`, not over the HTTP endpoints. Connect with the model id `qwen-audio-3-1-asr-message` and send your EmpirioLabs API key as an `Authorization: Bearer` header on the handshake. Append base64 16-bit PCM audio and read transcript events back while the speaker is still talking. A browser cannot set headers on a WebSocket, so open this connection from your server and relay audio to the browser over your own socket.

| | |
| --- | --- |
| Model id | `qwen-audio-3-1-asr-message` |
| Provider | Alibaba Cloud |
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
"""Qwen Audio 3.1 ASR Message, Python (websockets).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install websockets
https://empiriolabs.ai/models/qwen-audio-3-1-asr-message
"""

import asyncio, base64, json, os, websockets

URL = "wss://api.empiriolabs.ai/v1/realtime?model=qwen-audio-3-1-asr-message"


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

- [Qwen Audio 3.1 ASR Message pricing and specs](https://empiriolabs.ai/models/qwen-audio-3-1-asr-message)
- [Qwen Audio 3.1 ASR Message API reference](https://docs.empiriolabs.ai/models/qwen-audio-3-1-asr-message)

[All EmpirioLabs AI examples](../../README.md)
