"""HappyOyster 1.5, Python (websockets).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install websockets
https://empiriolabs.ai/models/happyoyster-1-5
"""

import asyncio, base64, json, os, struct, websockets

URL = "wss://api.empiriolabs.ai/v1/realtime?model=happyoyster-1-5"
# Each binary frame starts with a 16-byte big-endian header: kind (1 video, 2 audio),
# flags (bit 0: keyframe), 2 reserved bytes, then the timestamp and the duration in
# microseconds. One H.264 access unit or one 20 ms Opus packet follows it.
HEADER = struct.Struct(">BBHdI")


async def steer(ws):
    # Walk forward for 4 seconds, then look left for 2: a held control is sent again
    # every 100 ms, then once more with everything back at none.
    for move, look in [("forward", "none")] * 40 + [("none", "left")] * 20:
        await ws.send(json.dumps({"type": "input.control", "move": move, "look": look}))
        await asyncio.sleep(0.1)
    await ws.send(json.dumps({"type": "input.control", "move": "none", "look": "none"}))
    await ws.send(json.dumps({"type": "stream.end"}))


async def main():
    with open("first-frame.jpg", "rb") as picture:  # your picture: the world starts from it
        first_frame = "data:image/jpeg;base64," + base64.b64encode(picture.read()).decode()
    with open("world.h264", "wb") as video:
        async with websockets.connect(
            URL,
            additional_headers=[("Authorization", f"Bearer {os.environ['EMPIRIOLABS_API_KEY']}")],
            max_size=None,
        ) as ws:
            async for message in ws:
                if isinstance(message, bytes):
                    kind, flags, _, timestamp_us, duration_us = HEADER.unpack_from(message)
                    if kind == 1:
                        video.write(message[HEADER.size:])  # H.264 Annex B: ffplay world.h264
                    continue
                event = json.loads(message)
                if event["type"] == "session.created":
                    await ws.send(json.dumps({
                        "type": "world.create",
                        "mode": "adventure",
                        "prompt": "A lighthouse on a windy cliff at sunset, seen from the coastal path.",
                        "image": first_frame,
                    }))
                elif event["type"] == "world.ready":
                    print("world:", event["world"]["id"])  # world.load opens it again later
                    await ws.send(json.dumps({"type": "stream.start", "max_duration_seconds": 60}))
                elif event["type"] == "stream.started":
                    steering = asyncio.create_task(steer(ws))
                elif event["type"] == "stream.ended":
                    print("billed seconds:", event["billed_seconds"])
                    if video.tell() == 0:
                        break  # no picture arrived, so no recording follows
                elif event["type"] == "stream.recording":
                    print("recording:", (event["recording"] or {}).get("url"))  # an MP4, or None
                    break
                elif event["type"] == "error":
                    raise RuntimeError(f"{event['error']['code']}: {event['error']['message']}")


asyncio.run(main())
