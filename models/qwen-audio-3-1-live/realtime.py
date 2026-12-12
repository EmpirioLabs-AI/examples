"""Qwen Audio 3.1 Live, Python (websockets).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install websockets
https://empiriolabs.ai/models/qwen-audio-3-1-live
"""

import asyncio, base64, json, os, websockets

URL = "wss://api.empiriolabs.ai/v1/realtime?model=qwen-audio-3-1-live"


async def receive(ws):
    speaking = None
    async for raw in ws:
        event = json.loads(raw)
        if event["type"] == "session.output_audio.delta":
            ...  # base64 24 kHz audio chunk, append to your playback buffer
        elif event["type"] in ("session.input_transcript.delta", "session.output_transcript.delta"):
            # your words as the model heard them, then the reply's subtitles
            who = "you" if event["type"] == "session.input_transcript.delta" else "model"
            if who != speaking:
                print(f"\n{who}:", end=" ")
                speaking = who
            print(event["delta"], end="", flush=True)
        elif event["type"] == "session.closed":
            print()
            return


async def main():
    async with websockets.connect(
        URL,
        additional_headers=[("Authorization", f"Bearer {os.environ['EMPIRIOLABS_API_KEY']}")],
        max_size=None,
    ) as ws:
        print(json.loads(await ws.recv())["type"])  # session.created
        await ws.send(json.dumps({
            "type": "session.update",
            "session": {
                "model": "qwen-audio-4.0-realtime-preview",
                "turn_detection": {"type": "duplex"},
                "voice": "yunshu",
                "instructions": "Always answer out loud right away, in English, in one short sentence.",
            },
        }))
        while True:  # the settings apply before the first audio
            event = json.loads(await ws.recv())
            if event["type"] == "error":
                raise RuntimeError(event["error"]["message"])
            if event["type"] == "session.updated":
                break
        receiver = asyncio.create_task(receive(ws))
        # read_microphone_chunks() is your audio source: an async iterator of
        # 20 ms frames of 16-bit mono PCM at 16 kHz.
        async for chunk in read_microphone_chunks():
            await ws.send(json.dumps({
                "type": "session.input_audio.append",
                "audio": base64.b64encode(chunk).decode(),
            }))
        await ws.send(json.dumps({"type": "session.close"}))
        await receiver

asyncio.run(main())
