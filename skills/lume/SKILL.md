# Lume

## Source and install

- Install Lume from https://github.com/lume/lume with `npm install lume`. The library is MIT licensed.

- Use Lume when a web page needs 3D content written as HTML elements, such as a product viewer, a 3D hero section, or an interactive scene, without writing raw WebGL or Three.js setup code.

- Import the elements once with `import 'lume'` in a module script, which registers the custom elements, then write the scene in HTML.

## Build a scene

- Wrap all 3D content in a `<lume-scene>` element and place lights, a camera rig, and objects inside it.

```html
<lume-scene id="scene" perspective="800" webgl background="https://assets.codepen.io/191583/airplane-hanger-env-map.jpg" physically-correct-lights>
  <lume-directional-light position="500 0 200" intensity="12" align-point="0.5 0.5"></lume-directional-light>
  <lume-ambient-light color="white" intensity="0.6"></lume-ambient-light>
  <lume-camera-rig active distance="200" max-distance="700" min-distance="100"></lume-camera-rig>
  <lume-gltf-model id="model" rotation="0 45 0" size="2 2 0" src="./models/DamagedHelmet.glb" scale="50 50 50" center-geometry></lume-gltf-model>
</lume-scene>

<script type="module">
  import 'lume'

  const model = document.getElementById('model')

  model.on('MODEL_LOAD', () => {
    model.three.traverse(node => {
      if (node.isMesh) {
        node.castShadow = true
        node.receiveShadow = true
      }
    })
  })
</script>
```

- Set the camera perspective with the `perspective` attribute, enable WebGL rendering with `webgl`, and enable physically correct lighting with `physically-correct-lights`.

- Position the camera with `<lume-camera-rig>`, using `active` for the current view, `distance` for the starting distance, and `min-distance` and `max-distance` to limit zooming.

- Load a 3D model with `<lume-gltf-model src="...">` and center its geometry with `center-geometry`.

## Add shapes and animate

- Add primitives as elements, such as `<lume-box size="1 2 3">`, and set their `size`, `position`, `rotation`, and `color` attributes.

- Center an object in its parent with `align-point="0.5 0.5 0.5"` and `mount-point="0.5 0.5 0.5"`.

- Animate with the `Motor` system, and listen for model events such as `MODEL_LOAD` on the element when the underlying Three.js objects must be touched.

- Reach the underlying Three.js object through `element.three` when Lume has no HTML attribute for the tweak wanted, because every element wraps a Three.js object.

## Avoid common mistakes

- Import `'lume'` before the elements are used, because the custom elements do not exist until the module registers them.

- Put lights inside the camera rig with `slot="camera-child"` when the lights must follow the camera instead of staying fixed in the scene.

- Use instanced meshes for repeated objects and update only changed properties when many objects must stay fast.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Lume on GitHub](https://github.com/lume/lume) for the README, the examples, and the package list.

## Alternatives for better results

- Use Lume for 3D scenes written as HTML elements and use Three.js directly when the scene needs raw WebGL control instead of the element layer.
