# TweenJS

## Source and install

- Install TweenJS from https://github.com/CreateJS/TweenJS. The library is MIT licensed and part of the CreateJS suite.

- Install the classic global build with `npm install tweenjs`.

- Install the modern ES module build with `npm install @createjs/tweenjs --save` and import from it with `import { Tween } from "@createjs/tweenjs"`.

- Use TweenJS when a plain object or a display object needs numeric or CSS properties tweened over time, with or without EaselJS.

## Build a tween

- Get a tween with `createjs.Tween.get(target)` and chain `.to()`, `.wait()`, `.set()`, and `.call()` steps. Steps are deterministic and position settable.

```js
var tween = createjs.Tween.get(myTarget)
  .to({ x: 300 }, 400)
  .set({ label: "hello!" })
  .wait(500).to({ alpha: 0, visible: false }, 1000)
  .call(onComplete);
```

- Pass the easing function as the third argument of `.to()`. It defaults to linear.

```js
createjs.Tween.get(target).to({ alpha: 1 }, 1000, createjs.Ease.quadInOut).call(handleComplete);
```

- Pass configuration as the second argument of `Tween.get`. Set `loop` to repeat, `useTicks` to count durations in ticks instead of milliseconds, `css` to enable CSS mapping, and `ignoreGlobalPause` to keep ticking while Ticker is paused.

```js
createjs.Tween.get(target, { loop: true, useTicks: true, css: true, ignoreGlobalPause: true }).to({ x: 300 }, 400);
```

- Pass `true` as the third argument of `Tween.get` to remove any existing tweens on the target first, as in `createjs.Tween.get(target, null, true)`.

- Group several tweens with the `Timeline` class when they must play together as one unit.

## Drive the tick

- TweenJS advances on Ticker ticks by default. Add a listener with `createjs.Ticker.on("tick", tick)` or `createjs.Ticker.addEventListener("tick", handler)`.

- Set the frame rate with `createjs.Ticker.framerate = 40` and the timing mode with `createjs.Ticker.timingMode = createjs.Ticker.RAF_SYNCHED`.

- Call `Tween.tick(delta, paused)` directly only when driving the loop with a custom heartbeat instead of Ticker.

## Avoid common mistakes

- Treat actions as ordered but not precisely timed. `.call()`, `.set()`, `.play()`, and `.pause()` run in order, but not at the exact moment shown in the chain, which can surprise interacting tweens.

- Never install `tweenjs` and `@createjs/tweenjs` for the same code path. Pick the classic global build or the modern module build and keep one import style.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [TweenJS on GitHub](https://github.com/CreateJS/TweenJS) for the README and the examples.

- [TweenJS API docs](https://createjs.com/docs/tweenjs/) for the full class reference, including Tween, Timeline, Ease, and Ticker.

## Alternatives for better results

- Use TweenJS for simple chained property tweens inside a CreateJS project and use Shifty or Motion when the task needs promises, playback control, or a framework specific API.
