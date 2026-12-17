# HappyOyster 1.0 API examples

Live interactive worlds with sound, streamed as you play: explore a world built from a picture, or direct a story with text, pauses and rewinds.

HappyOyster 1.0 streams a live world over a WebSocket at `wss://api.empiriolabs.ai/v1/realtime?model=happyoyster-1-0`, not over the HTTP endpoints. Connect with the model id `happyoyster-1-0` and send your EmpirioLabs API key as an `Authorization: Bearer` header on the handshake. Send `world.create` to build a world and `stream.start` to stream it, then steer it while it plays. Video arrives as H.264 and sound as Opus, in binary frames that each start with a 16-byte header. In a web page, use a client secret instead of your API key: your server creates one with `POST /v1/realtime/client_secrets`, and the page connects with the `url` and `value` of the response.

| | |
| --- | --- |
| Model id | `happyoyster-1-0` |
| Provider | Alibaba Cloud |
| Category | World Models |
| Endpoint | `WEBSOCKET /v1/realtime` |

## Run

```bash
eval "$(python ../../login.py)"   # sign in, or: export EMPIRIOLABS_API_KEY="sk-empiriolabs-..."
pip install websockets && python realtime.py
bash request.sh
# browser.js runs in your web page: its first lines say what the page and your server need
```

## Python (websockets)

[`realtime.py`](realtime.py)

```python
"""HappyOyster 1.0, Python (websockets).

Sign in first with login.py at the repository root, or set EMPIRIOLABS_API_KEY to an API key from
https://platform.empiriolabs.ai/dashboard/api-keys.
Requires: pip install websockets
https://empiriolabs.ai/models/happyoyster-1-0
"""

import asyncio, base64, json, os, struct, websockets

URL = "wss://api.empiriolabs.ai/v1/realtime?model=happyoyster-1-0"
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
```

## cURL: create a client secret

[`request.sh`](request.sh)

```bash
#!/usr/bin/env bash
# HappyOyster 1.0, cURL: create a client secret
# https://empiriolabs.ai/models/happyoyster-1-0
set -euo pipefail
: "${EMPIRIOLABS_API_KEY:?Sign in first with login.py at the repository root, or set an API key from https://platform.empiriolabs.ai/dashboard/api-keys}"

curl https://api.empiriolabs.ai/v1/realtime/client_secrets \
  -H "Authorization: Bearer $EMPIRIOLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "happyoyster-1-0"
  }'
```

## JavaScript (browser)

[`browser.js`](browser.js)

```javascript
// HappyOyster 1.0, JavaScript (browser).
// https://empiriolabs.ai/models/happyoyster-1-0
// Runs in a web page, not in a terminal, and never holds your API key.
// Your server makes the request in request.sh and passes the client secret to the page.

// Your server creates the client secret (the cURL above) and returns its JSON:
// "/world-secret" stands for that route of yours. The page never sees your API key.
// The page: <canvas id="world"></canvas> <input id="picture" type="file" accept="image/*">
// <button id="play">Play</button>. W A S D move, the arrow keys look, Space jumps, Esc ends.
document.querySelector("#play").onclick = async () => {
  const sound = new AudioContext(); // made in the click, so the page may play sound
  const firstFrame = await new Promise((done) => {
    const reader = new FileReader();
    reader.onload = () => done(reader.result); // a data URL
    reader.readAsDataURL(document.querySelector("#picture").files[0]);
  });
  const secret = await (await fetch("/world-secret", { method: "POST" })).json();
  play(secret, sound, firstFrame, document.querySelector("#world"));
};

function play(secret, sound, firstFrame, canvas) {
  const ws = new WebSocket(secret.url, ["empirio.realtime.v1", `empirio-token.${secret.value}`]);
  ws.binaryType = "arraybuffer";
  const send = (event) => ws.send(JSON.stringify(event));
  const painter = canvas.getContext("2d");
  const video = new VideoDecoder({
    output: (frame) => { painter.drawImage(frame, 0, 0, canvas.width, canvas.height); frame.close(); },
    error: console.error,
  });
  let playAt = 0;
  const audio = new AudioDecoder({
    output: (data) => {
      const buffer = sound.createBuffer(data.numberOfChannels, data.numberOfFrames, data.sampleRate);
      for (let channel = 0; channel < data.numberOfChannels; channel++) {
        data.copyTo(buffer.getChannelData(channel), { planeIndex: channel, format: "f32-planar" });
      }
      data.close();
      const source = sound.createBufferSource();
      source.buffer = buffer;
      source.connect(sound.destination);
      playAt = Math.max(playAt, sound.currentTime + 0.05);
      source.start(playAt);
      playAt += buffer.duration;
    },
    error: console.error,
  });
  const held = new Set();
  let running = false, needKey = true, repeat = null;

  ws.onmessage = ({ data }) => {
    if (data instanceof ArrayBuffer) {
      // 16-byte big-endian header: kind (1 video, 2 audio), flags (bit 0: keyframe),
      // 2 reserved bytes, timestamp and duration in microseconds; then the payload.
      const header = new DataView(data);
      const kind = header.getUint8(0), key = (header.getUint8(1) & 1) === 1;
      const chunk = { timestamp: header.getFloat64(4), duration: header.getUint32(12), data: new Uint8Array(data, 16) };
      if (kind === 1 && video.state === "configured" && (key || !needKey)) {
        needKey = false;
        video.decode(new EncodedVideoChunk({ type: key ? "key" : "delta", ...chunk }));
      } else if (kind === 2 && audio.state === "configured") {
        audio.decode(new EncodedAudioChunk({ type: "key", ...chunk }));
      }
      return;
    }
    const event = JSON.parse(data);
    if (event.type === "session.created") {
      send({ type: "world.create", mode: "adventure", prompt: "A lighthouse on a windy cliff at sunset, seen from the coastal path.", image: firstFrame });
    } else if (event.type === "world.ready") {
      send({ type: "stream.start", max_duration_seconds: 60 });
    } else if (event.type === "stream.started" || event.type === "stream.video") {
      const config = event.type === "stream.started" ? event.stream.video : event.video;
      video.configure({ codec: config.codec, optimizeForLatency: true }); // SPS and PPS come in band
      needKey = true;
      canvas.width = config.width;
      canvas.height = config.height;
      running = true;
    } else if (event.type === "stream.audio") {
      audio.configure({ codec: event.audio.codec, sampleRate: event.audio.sample_rate, numberOfChannels: event.audio.channels });
    } else if (event.type === "stream.ended") {
      running = false;
      clearInterval(repeat);
      console.log("billed seconds", event.billed_seconds);
    } else if (event.type === "stream.recording") {
      console.log("recording", event.recording && event.recording.url); // an MP4, or null
    } else if (event.type === "error") {
      console.error(event.error.code, event.error.message);
    }
  };

  // A held key's control is sent again every 100 ms; letting go of the last key sends
  // one with everything back at none.
  const axis = (a, b) => (held.has(a[0]) ? a[1] : held.has(b[0]) ? b[1] : "");
  const join = (...parts) => parts.filter(Boolean).join("_") || "none";
  const control = () => ({
    type: "input.control",
    move: join(axis(["KeyW", "forward"], ["KeyS", "back"]), axis(["KeyA", "left"], ["KeyD", "right"])),
    look: join(axis(["ArrowUp", "up"], ["ArrowDown", "down"]), axis(["ArrowLeft", "left"], ["ArrowRight", "right"])),
    action: held.has("Space") ? "jump" : "none",
  });
  const steer = () => {
    clearInterval(repeat);
    if (!running) return;
    send(control());
    if (held.size) repeat = setInterval(() => running && send(control()), 100);
  };
  const keys = new Set(["KeyW", "KeyA", "KeyS", "KeyD", "ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight", "Space"]);
  addEventListener("keydown", (e) => {
    if (e.code === "Escape") { if (running) send({ type: "stream.end" }); return; }
    if (!keys.has(e.code)) return;
    e.preventDefault();
    if (!held.has(e.code)) { held.add(e.code); steer(); }
  });
  addEventListener("keyup", (e) => { if (held.delete(e.code)) steer(); });
}
```

## Links

- [HappyOyster 1.0 pricing and specs](https://empiriolabs.ai/models/happyoyster-1-0)
- [HappyOyster 1.0 API reference](https://docs.empiriolabs.ai/models/happyoyster-1-0)
- [Try HappyOyster 1.0 in the Playground](https://platform.empiriolabs.ai/dashboard/playground?model=happyoyster-1-0)

[All EmpirioLabs AI examples](../../README.md)
