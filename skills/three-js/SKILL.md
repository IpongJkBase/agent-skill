# Three.js

## Source and install

- Install Three.js from https://github.com/mrdoob/three.js with `npm install three`. The library is MIT licensed.

- Use Three.js when a web page needs a lightweight 3D scene with raw WebGL or WebGPU rendering, custom shaders, and full control over the render loop.

- Import the whole library with `import * as THREE from 'three'` and load addons from `three/addons`, which maps to the `examples/jsm` directory.

## Render a first scene

- Create a camera, a scene, a mesh, and a renderer, then animate with `renderer.setAnimationLoop`.

```js
import * as THREE from 'three'

const width = window.innerWidth
const height = window.innerHeight

const camera = new THREE.PerspectiveCamera(70, width / height, 0.01, 10)
camera.position.z = 1

const scene = new THREE.Scene()

const geometry = new THREE.BoxGeometry(0.2, 0.2, 0.2)
const material = new THREE.MeshNormalMaterial()

const mesh = new THREE.Mesh(geometry, material)
scene.add(mesh)

const renderer = new THREE.WebGLRenderer({ antialias: true })
renderer.setSize(width, height)
renderer.setAnimationLoop(animate)
document.body.appendChild(renderer.domElement)

function animate(time) {
  mesh.rotation.x = time / 2000
  mesh.rotation.y = time / 1000
  renderer.render(scene, camera)
}
```

- Pass the camera field of view in degrees, the aspect ratio, and the near and far clipping planes to `PerspectiveCamera`, in that order.

- Append `renderer.domElement` to the page so the canvas appears, and call `renderer.setSize` again whenever the window resizes.

## Animate with the loop

- Drive animation with `renderer.setAnimationLoop(animate)` rather than a manual `requestAnimationFrame`, because the renderer owns the frame scheduling and passes the elapsed time to the callback.

- Rotate, move, or scale objects inside the callback and call `renderer.render(scene, camera)` once per frame at the end of it.

## Avoid common mistakes

- Write ESM code, because the package declares `"type": "module"` and the modern builds are modules, with a CommonJS build kept for compatibility.

- Clone shallowly when the source is needed, because the full history is about 2 GB and the README recommends `git clone --depth=1 https://github.com/mrdoob/three.js.git`.

- Reach the docs, the manual, and the examples at https://threejs.org, and ask questions on the forum at https://discourse.threejs.org.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Three.js on GitHub](https://github.com/mrdoob/three.js) for the README and the source.
- [Three.js docs](https://threejs.org) for the manual and the examples.

## Alternatives for better results

- Use Three.js for a lightweight 3D library close to WebGL and use Babylon.js when a full game engine with a playground and built-in tooling is wanted.
