"""Qwen3.8 LiveTranslate Flash Realtime, Python (websockets).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install websockets
https://empiriolabs.ai/models/qwen3-8-livetranslate-flash-realtime
"""

import asyncio, base64, json, os, websockets

URL = "wss://api.empiriolabs.ai/v1/realtime?model=qwen3-8-livetranslate-flash-realtime"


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
