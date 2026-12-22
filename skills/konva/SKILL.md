# Konva

## Source and install

- Install Konva from https://github.com/konvajs/konva with `npm install konva`. The library is MIT licensed, and the LICENSE file in the repo contains the MIT license text.

- Import it with `import Konva from 'konva'` or load it from a CDN with `<script src="https://unpkg.com/konva@10/konva.min.js"></script>`.

- Use Konva when a web app needs interactive 2D canvas graphics such as a design editor, a whiteboard, or a diagram tool, with a scene graph, events, drag and drop, and export.

## Build a stage

- Create a `Stage`, add a `Layer` to it, add shapes to the layer, and draw the layer.

```js
import Konva from 'konva'

const container = document.createElement('div')
document.body.appendChild(container)

const stage = new Konva.Stage({ container, width: 600, height: 400 })
const layer = new Konva.Layer()
const box = new Konva.Rect({
  x: 50,
  y: 50,
  width: 120,
  height: 80,
  fill: '#00a8e8',
  draggable: true,
})

layer.add(box)
stage.add(layer)
```

- Pass the container element, the width, and the height to the stage, and set `draggable: true` on any shape that must move with the pointer.

- Listen for pointer events on a shape with `box.on('mouseover', ...)` and `box.on('mouseout', ...)`, and change the cursor through `document.body.style.cursor` inside those handlers.

## Animate with Konva.Animation

- Animate per frame with `Konva.Animation`, which takes an update function and the layer or layers to redraw, and start it with `anim.start()`.

```js
const anim = new Konva.Animation(function (frame) {
  const time = frame.time
  const timeDiff = frame.timeDiff
  const frameRate = frame.frameRate

  const radius = 50
  const x = radius * Math.cos((frame.time * 2 * Math.PI) / 2000) + 100
  const y = radius * Math.sin((frame.time * 2 * Math.PI) / 2000) + 100

  rect.position({ x, y })
}, layer)

anim.start()
```

- Read the elapsed time from `frame.time`, the time since the last frame from `frame.timeDiff`, and the current frame rate from `frame.frameRate`.

- Update only node properties inside the update function, such as position, rotation, scale, width, height, radius, and colors, because the animation engine redraws the layer itself.

- Stop the loop with `anim.stop()` when the animation must pause.

## Tween a node instead

- Tween a node to a new state with `Konva.Tween`, or use the shorter `node.to({...})` form for the same effect.

```js
const tween = new Konva.Tween({
  node: rect,
  duration: 1,
  x: 140,
  rotation: Math.PI * 2,
  opacity: 1,
  strokeWidth: 6,
})

tween.play()
```

- Set the duration in seconds, pick an easing from `Konva.Easings`, and run `onFinish` when the tween must trigger follow-up work.

## Avoid common mistakes

- Keep animated shapes on their own layer, because a layer redraws as a whole and a static layer must not redraw every frame.

- Use the framework bindings as separate packages, with `react-konva`, `vue-konva`, `svelte-konva`, or `ng2-konva`, instead of importing the core package into a framework app directly.

- Import the minimal bundle with `import Konva from 'konva/lib/Core'` only when the missing shapes and filters are added back by hand, such as `import { Rect } from 'konva/lib/shapes/Rect'`.

- Install a rendering backend for Node.js with `npm install konva canvas` or `npm install konva skia-canvas`, import `'konva/canvas-backend'` or `'konva/skia-backend'`, and omit the stage container.

- Add `"dom"` to `lib` in `tsconfig.json` when TypeScript is used.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Konva on GitHub](https://github.com/konvajs/konva) for the README and the quick look example.
- [Konva docs](https://konvajs.org/docs/overview.html) for the overview, the animation tutorial, and the performance tips.

## Alternatives for better results

- Use Konva for interactive 2D canvas apps with a scene graph and use Two.js when the goal is drawing shapes across SVG, canvas, and WebGL renderers without the editor tooling.
