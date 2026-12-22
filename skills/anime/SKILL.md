# anime.js

## Source and install

- Install anime.js from https://github.com/juliangarnier/anime with `npm i animejs`. The library is MIT licensed.

- Use version 4, verified as 4.1.3 on npm at authoring time. The current README documents the v4 API only.

- Use anime.js for a fast, multipurpose, lightweight animation library that works with CSS properties, SVG, DOM attributes, and JavaScript objects.

## Animate with v4

- Import named ES module functions from `'animejs'`. Animate a target with `animate()` and stagger delays with `stagger()`.

```js
import {
  animate,
  stagger,
} from 'animejs';

animate('.square', {
  x: 320,
  rotate: { from: -180 },
  duration: 1250,
  delay: stagger(65, { from: 'center' }),
  ease: 'inOutQuint',
  loop: true,
  alternate: true
});
```

- Build timelines with `createTimeline` from the full v4 documentation at https://animejs.com.

## Avoid common mistakes

- Never write v3 code against a v4 install. The v3 global `anime({...})` call is not the documented v4 API, so old snippets fail as written.

- Read the v3 to v4 migration guide linked from the README before porting v3 code.

- Expect only the ES module import form in the README. No UMD, global script, or CommonJS usage is shown there.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [anime.js v4 documentation](https://animejs.com) for the full API, including timelines, stagger options, and easings.

- [anime.js on GitHub](https://github.com/juliangarnier/anime) for the README and the v3 migration guide.

## Alternatives for better results

- Use anime.js for lightweight DOM and SVG animation with a simple API and use Motion when the project needs React components, gestures, layout transitions, or scroll linked effects.
