# Shifty

## Source and install

- Install Shifty from https://github.com/jeremyckahn/shifty with `npm install --save shifty`. The library is MIT licensed.

- Use Shifty when a tween needs promises, playback control, and clean interruption handling, such as animating DOM elements from changing data.

## Tween with promises

- Import `tween` from `'shifty'` and await it. It resolves to an object with `tweenable`, which chains further tweens with `tweenable.tween({...})`.

```js
import { tween } from 'shifty'

;(async () => {
  const element = document.querySelector('#tweenable')

  const { tweenable } = await tween({
    render: ({ scale, x }) => {
      element.style.transform = `translateX(${x}px) scale(${scale})`
    },
    easing: 'easeInOutQuad',
    duration: 500,
    from: { scale: 1, x: 0 },
    to: { x: 200 },
  })

  await tweenable.tween({ to: { x: 0 } })
  await tweenable.tween({ to: { scale: 3 } })
})()
```

- Pass `from`, `to`, `duration` in milliseconds, `easing`, and `render` in every tween config. The `render` callback receives the current state and paints it.

- Load it through CommonJS with `const { tween } = require('shifty')` or through AMD with `define(['shifty'], ...)` when no ES modules are involved.

## Control playback

- Control a single tween through its `Tweenable` instance, including `setState()`, the `state` getter, and the playback getters.

- Attach extra data with the `data` property and reach the easing collection at `Tweenable.easing`.

- Set a custom scheduling function with `Tweenable.setScheduleFunction` when the default timing does not fit.

## Avoid common mistakes

- Write v3 code, not v2 code. Version 3 removed `step` in favour of `render`, renamed `Tweenable.formulas` to `Tweenable.easing`, `attachment` to `data`, `set()` to `setState()`, and `get()` to the `state` getter.

- Pass `(state, timeElapsed, data)` to render handlers in v3, because the parameter order changed from v2.

- Call `shouldScheduleUpdate(false)` in test setup when Jest warns about an open handle keeping Jest from exiting.

- Expect support for evergreen browsers, Safari, and Node 10 and newer. Internet Explorer needs v2.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Shifty on GitHub](https://github.com/jeremyckahn/shifty) for the README, the getting started guide, and the API docs.

## Alternatives for better results

- Use Shifty for promise based tweening with mid-tween interruption and use Ola when a value must glide smoothly toward a moving target without explicit playback control.
