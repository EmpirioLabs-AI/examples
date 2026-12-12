# Seed Live Interpretation 2.0 API examples

Live WebSocket interpretation between Chinese or English and 46 languages, returning translated text or speech in the speaker's own voice.

Seed Live Interpretation 2.0 is spoken translation over a WebSocket at `wss://api.empiriolabs.ai/v1/realtime?model=seed-live-interpretation-2-0`, not over the HTTP endpoints. Connect with the model id `seed-live-interpretation-2-0` and send your EmpirioLabs API key as an `Authorization: Bearer` header on the handshake. Set the target language with a session.update before you send audio. Audio travels both ways as base64 16-bit PCM. A browser cannot set headers on a WebSocket, so open this connection from your server and relay audio to the browser over your own socket.

| | |
| --- | --- |
| Model id | `seed-live-interpretation-2-0` |
| Provider | ByteDance |
| Category | Audio Generation |
| Endpoint | `WEBSOCKET /v1/realtime` |

## Run

```bash
eval "$(python ../../login.py)"   # sign in, or: export EMPIRIOLABS_API_KEY="sk-empiriolabs-..."
pip install websockets && python realtime.py
```

## Python (websockets)

[`realtime.py`](realtime.py)

```python
"""Seed Live Interpretation 2.0, Python (websockets).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install websockets
https://empiriolabs.ai/models/seed-live-interpretation-2-0
"""

import asyncio, base64, json, os, websockets

URL = "wss://api.empiriolabs.ai/v1/realtime?model=seed-live-interpretation-2-0"


async def send_audio(ws):
    # read_microphone_chunks() is your audio source: an async iterator of
    # small chunks of 16-bit mono PCM at 16 kHz.
    async for chunk in read_microphone_chunks():
        await ws.send(json.dumps({
            "type": "input_audio_buffer.append",
            "audio": base64.b64encode(chunk).decode(),
        }))


async def main():
    async with websockets.connect(
        URL,
        additional_headers=[("Authorization", f"Bearer {os.environ['EMPIRIOLABS_API_KEY']}")],
        max_size=None,
    ) as ws:
        print(json.loads(await ws.recv())["type"])  # session.created
        await ws.send(json.dumps({
            "type": "session.update",
            "session": {"translation": {"language": "zh"}},  # the language to translate into
        }))
        while True:  # the settings apply before the first audio
            event = json.loads(await ws.recv())
            if event["type"] == "error":
                raise RuntimeError(event["error"]["message"])
            if event["type"] == "session.updated":
                break
        sender = asyncio.create_task(send_audio(ws))
        while True:
            try:
                event = json.loads(await asyncio.wait_for(ws.recv(), 10))
            except asyncio.TimeoutError:
                if sender.done():
                    break  # the audio has ended and its last translation is in
                continue
            if event["type"] == "response.audio.delta":
                ...  # base64 audio chunk, append to your playback buffer
            elif event["type"] == "response.audio_transcript.delta":
                print(event["delta"], end="", flush=True)  # the translated words
            elif event["type"] == "response.done":
                print()

asyncio.run(main())
```

## Links

- [Seed Live Interpretation 2.0 pricing and specs](https://empiriolabs.ai/models/seed-live-interpretation-2-0)
- [Seed Live Interpretation 2.0 API reference](https://docs.empiriolabs.ai/models/seed-live-interpretation-2-0)

[All EmpirioLabs AI examples](../../README.md)
