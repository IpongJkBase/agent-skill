# Babylon.js

## Source and install

- Install Babylon.js from https://github.com/BabylonJS/Babylon.js. The engine is licensed under Apache License 2.0, not MIT.

- Install the UMD package with `npm install babylonjs --save` and import the whole namespace with `import * as BABYLON from 'babylonjs'`, or install the tree-shakable ES6 packages with `npm install @babylonjs/core --save` and import per file, such as `import { Scene } from '@babylonjs/core/scene'`.

- Use Babylon.js when a web project needs a full 3D game or rendering engine with cameras, lights, meshes, materials, physics, and a playground for prototyping.

## Render a first scene

- Create an `Engine` from a canvas, build a `Scene` with a camera, a light, and meshes, then run the render loop.

```js
import * as BABYLON from 'babylonjs'

const canvas = document.getElementById('renderCanvas')
const engine = new BABYLON.Engine(canvas, true, { preserveDrawingBuffer: true, stencil: true })

const createScene = function () {
  const scene = new BABYLON.Scene(engine)

  const camera = new BABYLON.FreeCamera('camera1', new BABYLON.Vector3(0, 5, -10), scene)
  camera.setTarget(BABYLON.Vector3.Zero())
  camera.attachControl(canvas, false)

  const light = new BABYLON.HemisphericLight('light1', new BABYLON.Vector3(0, 1, 0), scene)

  const sphere = BABYLON.MeshBuilder.CreateSphere('sphere1', { segments: 16, diameter: 2, sideOrientation: BABYLON.Mesh.FRONTSIDE }, scene)
  sphere.position.y = 1

  const ground = BABYLON.MeshBuilder.CreateGround('ground1', { width: 6, height: 6, subdivisions: 2, updatable: false }, scene)

  return scene
}

const scene = createScene()

engine.runRenderLoop(function () {
  scene.render()
})

window.addEventListener('resize', function () {
  engine.resize()
})
```

- Give every camera, light, and mesh a name as its first argument, because the scene graph addresses objects by name.

- Attach the camera to the canvas with `attachControl` so mouse and touch input move it, and call `engine.resize()` on window resize so the render surface follows the canvas.

## Choose the package style

- Use the UMD `babylonjs` package for quick starts and global `BABYLON` namespace code, and use `@babylonjs/core` when tree shaking matters, with one import per file such as `@babylonjs/core/scene` and `@babylonjs/core/Engines/engine`.

- Add the side-effect import `import '@babylonjs/core/Materials/standardMaterial'` in ES6 projects so the standard material is available as the default.

- Do not mix the two styles blindly, because the UMD package exposes one global namespace while the ES6 packages use per-file imports.

## Avoid common mistakes

- Treat the CDN at `https://cdn.babylonjs.com/babylon.js` as a learning tool only, because the README states it must not be used in production environments.

- Pass the scene variable itself to `CreateGround` in ES6 code. The ES6 README example passes `this._scene` where its own scene variable is named `scene`, so copy the variable name from the surrounding code instead.

- Add `'babylonjs'` to `types` in `tsconfig.json` when TypeScript is used with the UMD package.

- Find runnable examples and the full API at https://doc.babylonjs.com and https://playground.babylonjs.com.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Babylon.js on GitHub](https://github.com/BabylonJS/Babylon.js) for the README and the ES6 readme.
- [Babylon.js docs](https://doc.babylonjs.com) for the API reference and tutorials.

## Alternatives for better results

- Use Babylon.js for a full 3D engine with an editor and playground and use Three.js for a lighter 3D library that stays closer to raw WebGL.
