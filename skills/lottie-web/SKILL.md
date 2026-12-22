# lottie-web

## Source and install

- Install lottie-web from https://github.com/airbnb/lottie-web with `npm install lottie-web`. The library is MIT licensed.

- Load it from a script tag with the player file from `build/player/` or from cdnjs when no bundler is involved.

- Use lottie-web to play Adobe After Effects animations exported as JSON with Bodymovin, rendered natively on the web.

## Load an animation

- Call `lottie.loadAnimation()` with one object. Pass `animationData` or `path`, never both. Pick `renderer` as `svg`, `canvas`, or `html`.

```js
lottie.loadAnimation({
  container: element,
  renderer: 'svg',
  loop: true,
  autoplay: true,
  path: 'data.json'
});
```

- Set `loop` to `true`, `false`, or a number of loops. Set `autoplay` to `true` to start at once.

- Pass `rendererSettings` for a custom canvas context, `preserveAspectRatio`, `clearCanvas`, `progressiveLoad` for SVG, and `hideOnTransparent` for SVG.

## Control playback

- Control the returned animation instance with `play()`, `stop()`, `pause()`, `setSpeed(speed)`, `setDirection(direction)`, and `destroy()`.

- Jump with `goToAndStop(value, isFrame)` and `goToAndPlay(value, isFrame)`, where `isFrame` decides whether the value is a frame number or a time in seconds.

- Play a slice with `playSegments(segments, forceFlag)` and read the length with `getDuration(inFrames)`.

- Call the same controls globally on `lottie` itself, as in `lottie.play(name)`, `lottie.stop()`, and `lottie.setSpeed(speed)`.

## Listen for events

- Subscribe with `addEventListener` for `complete`, `loopComplete`, `enterFrame`, `segmentStart`, `config_ready`, `data_ready`, `data_failed`, `loaded_images`, `DOMLoaded`, and `destroy`.

```js
animation.addEventListener('complete', () => {
  console.log('animation finished');
});
```

- Load animations from markup instead by adding `class="lottie"` with `data-animation-path`, `data-anim-loop`, and `data-name`, then calling `lottie.searchAnimations()` after the page loads.

## Avoid common mistakes

- Deep clone `animationData` before calling `loadAnimation` twice with the same object when the animation contains repeaters, or the second load will share state with the first.

- Keep After Effects projects minimal. Real-time rendering slows down with huge shapes used only to mask a small part and with too many nodes. Gzip the animation JSON and the player.

- Call `lottie.setLocationHref(locationHref)` before generating the animation when a `<base>` tag breaks masks in Safari.

- Remember the unsupported list. Image sequences, videos, audio, and negative layer stretching are not supported.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [lottie-web on GitHub](https://github.com/airbnb/lottie-web) for the README, the full API list, and the supported features table.

## Alternatives for better results

- Use lottie-web for designer made After Effects animations shipped as JSON and use a code driven library such as Motion or Two.js when the animation must react to live data.
