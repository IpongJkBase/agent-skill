# gifenc

## Source and install

- Install gifenc from https://github.com/mattdesl/gifenc with `npm install gifenc`. The library is MIT licensed.

- Use gifenc when canvas RGBA frames must become a GIF in the browser or in Node.js, with full control over quantization, palettes, and per-frame options, and when speed matters more than dithering.

- Import it from the npm package with `import { GIFEncoder, quantize, applyPalette } from 'gifenc'` or load it from a CDN with `import { GIFEncoder, quantize, applyPalette } from 'https://unpkg.com/gifenc'`.

## Encode frames to a GIF

- Quantize the RGBA pixels to a palette of at most 256 colors, map the pixels to palette indexes, write each frame, and finish the stream.

```js
import { GIFEncoder, quantize, applyPalette } from 'gifenc'

const { data, width, height } = ctx.getImageData(0, 0, canvas.width, canvas.height)

const palette = quantize(data, 256)

const index = applyPalette(data, palette)

const gif = GIFEncoder()

gif.writeFrame(index, width, height, { palette })

gif.finish()

const output = gif.bytes()
```

- Get the RGBA data with `getImageData` from a canvas context, where `data` is a flat `Uint8ClampedArray` of per-pixel RGBA values.

- Pass `delay` in milliseconds, `repeat`, and `transparent` options to `writeFrame`, where `repeat` defaults to `0` for forever and `-1` means play once.

- Call `gif.finish()` after the last frame, because the stream is not a valid GIF without its end-of-stream marker, and read the result with `gif.bytes()` for a copy or `gif.bytesView()` for a direct view.

## Encode an animation with one palette

- Quantize once from a representative frame and call `applyPalette` on every frame against that same palette, so the whole animation shares one global color table.

- Pass `palette` only on the first `writeFrame` call when later frames share it, because the first palette becomes the global color table.

## Avoid common mistakes

- Expect no dithering support, so the encoder suits simple flat-style vector graphics better than photographs or video.

- Build a worker pool by hand when encoding must run off the main thread, because no built-in Web Worker API exists. Encode per-worker chunks with `GIFEncoder({ auto: false })` and merge them on the main thread.

- Reuse the stream with `gif.reset()` instead of creating a new encoder when a second GIF must be written from the same setup.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [gifenc on GitHub](https://github.com/mattdesl/gifenc) for the README and the full API reference.

## Alternatives for better results

- Use gifenc for fast low-level GIF encoding with manual palette control and use a canvas recorder or a video library when the output must be MP4 rather than GIF.
