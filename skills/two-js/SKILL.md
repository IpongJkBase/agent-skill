# Two.js

## Source and install

- Install Two.js from https://github.com/jonobr1/two.js with `npm install --save two.js`. The library is MIT licensed.

- Load it from a script tag with `<script src="js/two.min.js"></script>` when no bundler is involved.

- Use Two.js for a renderer agnostic two dimensional drawing API. The same code draws in SVG, Canvas 2D, and WebGL.

## Create a scene

- Create an instance with `new Two({...})` and attach it with `.appendTo()`. Import it as an ES module with `import Two from "two.js"`.

```js
var two = new Two({
  fullscreen: true,
  autostart: true
}).appendTo(document.body);

var rect = two.makeRectangle(two.width / 2, two.height / 2, 50, 50);
rect.fill = 'rgb(255, 100, 100)';
rect.noStroke();
```

- Make shapes with `two.makeRectangle(x, y, width, height)` and the other `make` methods. Style them through `fill`, `stroke`, and `noStroke()`.

- Group shapes with `two.makeGroup(...)` to move, rotate, and scale several shapes together. Group styling trickles down to each shape inside.

## Animate

- Start the built-in loop with `autostart: true` or call `two.play()`, which calls `two.update()` at 60 frames per second.

- Sync work with the loop through `two.bind('update', fn)`. Stop the loop with `two.pause()`.

```js
two.bind('update', function() {
  rect.rotation += 0.001;
});
```

- Clean up in frameworks by unbinding with `two.unbind("update")`, calling `two.pause()`, and removing `two.renderer.domElement`.

## Avoid common mistakes

- Expect no tree shaking on the main import. Importing the `Two` namespace pulls in all modules, so import specific modules from `two.js/src/...` when size matters.

- Install the separate `canvas` package for headless server rendering, then polyfill it with `Two.Utils.polyfill(canvas, Image)` and render one frame with `two.render()`.

- Build a custom bundle with `node ./utils/build` after editing `utils/build.js` when only some renderers are needed.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Two.js homepage](https://two.js.org/) for the guided examples, including groups, `two.play()`, and `two.bind('update', fn)`.

- [Two.js on GitHub](https://github.com/jonobr1/two.js) for the README, the source, and the examples.

## Alternatives for better results

- Use Two.js for flat vector shapes and scene graph animation across SVG, canvas, and WebGL, and use Three.js when the scene needs true 3D.
