# Proton

## Source and install

- Install Proton from https://github.com/drawcall/Proton with `npm install proton-engine --save`. The library is MIT licensed.

- Use Proton when a scene needs lightweight JavaScript particle effects such as fire, smoke, rain, fireworks, or explosions on canvas, DOM, WebGL, or pixels.

## Build an emitter

- Import the engine and the pieces of the effect from `'proton-engine'`, then create a `Proton` instance, an `Emitter`, and a renderer.

```js
import Proton, {
  Emitter, Rate, Span, Radius, Life, Velocity,
  Color, Alpha, CanvasRenderer,
} from 'proton-engine'

const proton = new Proton()
const emitter = new Emitter()

emitter.rate = new Rate(new Span(10, 20), 0.1)

emitter.addInitialize(new Radius(1, 12))
emitter.addInitialize(new Life(2, 4))
emitter.addInitialize(new Velocity(3, new Span(0, 360), 'polar'))

emitter.addBehaviour(new Color('ff0000', 'random'))
emitter.addBehaviour(new Alpha(1, 0))

emitter.p.x = canvas.width / 2
emitter.p.y = canvas.height / 2

emitter.emit(5)

proton.addEmitter(emitter)

const renderer = new CanvasRenderer(canvas)
proton.addRenderer(renderer)
```

- Set the emission rate with `Rate`, where the first argument is a `Span` of particles per burst and the second is the interval in seconds.

- Add initializers with `addInitialize` to set each particle's starting radius, life, and velocity, and add behaviours with `addBehaviour` to change color and alpha over its life.

- Call `emitter.emit(5)` once to start emitting, or call `emitter.preEmit` first when a scene such as wind, rain, or snow must already be full on the first frame.

## Drive the update loop

- Proton owns no timer, so call `proton.update()` once per animation frame from the host application.

```js
function tick() {
  requestAnimationFrame(tick)
  proton.update()
}

tick()
```

- Set `proton.fps = 60` when the display refresh rate exceeds 60 and a stable 60 FPS simulation is wanted.

## Choose a renderer

- Pick the renderer that matches the output, with `CanvasRenderer`, `DomRenderer`, `WebGLRenderer`, `PixelRenderer`, `EaselRenderer`, or `CustomRenderer`.

- Prefer `WebGLRenderer` over `CanvasRenderer` when `Proton.Body` and `Proton.Color` are used together.

- Learn `Proton.Span` first, because ranges drive almost every effect in the engine.

## Avoid common mistakes

- Install `proton-engine`, not `proton-js`. The npm package name changed from `proton-js` to `proton-engine` and the old name must not be used.

- Do not expect the setup snippet alone to animate. Without the `proton.update()` loop nothing moves.

- Reach the separate 3D and React variants through the links in the README when the plain 2D engine is not the target.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Proton on GitHub](https://github.com/drawcall/Proton) for the README and the examples.
- [Proton docs](https://projects.jpeer.at/proton/) for the full class reference.

## Alternatives for better results

- Use Proton for particle effects driven by emitters and use TweenJS when a single value must move from one state to another over a fixed duration.
