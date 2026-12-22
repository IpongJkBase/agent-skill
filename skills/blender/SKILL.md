# Blender

## Source and install

- Get Blender from https://github.com/blender/blender. Blender is released under the GNU General Public License, and Cycles is Apache 2.0.

- Download the desktop app from https://www.blender.org/download/. Builds exist for Windows, macOS, and Linux, and no registration or internet connection is needed to install or use it.

- This skill installs nothing. It is the playbook for scripting Blender with its Python API and for rendering from the command line.

- Use Blender when a project needs 3D modelling, sculpting, animation, or rendering, and when those tasks must run headless on a server or inside an automated pipeline.

## Script with the Python API

- Run Python inside Blender, because Blender embeds its own Python interpreter and provides the `bpy` module to it. Import `bpy` in the Text Editor, the Python Console, or a script run with `blender --python`, not from a plain system Python.

- Reach scene data through `bpy.data`, such as `bpy.data.objects`, `bpy.data.scenes`, and `bpy.data.materials`, and reach the current selection through `bpy.context`, such as `bpy.context.object` and `bpy.context.selected_objects`.

```python
import bpy

bpy.data.objects["Cube"].data.vertices[0].co.x += 1.0
```

- Create data with methods on the `bpy.data` collections, such as `bpy.data.meshes.new(name="MyMesh")`, because calling a class constructor such as `bpy.types.Mesh()` raises a `TypeError`.

- Call operators through `bpy.ops`, such as `bpy.ops.mesh.primitive_cube_add()`, and check `poll()` first when the operator needs a specific context, because a failed poll raises a `RuntimeError` about an incorrect context.

- Set the active object through `bpy.context.view_layer.objects.active`, because assigning to `bpy.context.active_object` directly raises an error.

- Register a custom operator or panel with `bpy.utils.register_class(...)` plus `register()` and `unregister()` functions.

## Render headless from the CLI

- Render without the interface with `blender -b <file> -o <output> -f <frame>`, using the long forms `--background`, `--render-output`, and `--render-frame` when readability matters.

```sh
blender -b animation.blend -o //render_ -F PNG -x 1 -a
blender -b file.blend -f 20 -- --cycles-device OPTIX
```

- Render a single frame with `-f` or `--render-frame <frame>`, which accepts relative frames such as `+1`, comma-separated lists, and ranges with `..`.

- Render the full frame range with `-a` or `--render-anim`, and set the range with `-s` or `--frame-start` and `-e` or `--frame-end`.

- Set the output path with `-o` or `--render-output <path>`, where a `//` prefix means relative to the blend file and `#` characters are replaced by the frame number.

- Pick the output format with `-F` or `--render-format`, such as `PNG`, `JPEG`, `TGA`, `OPEN_EXR`, or `FFMPEG`, and pick the render engine with `-E` or `--engine`, using `-E help` to list the engines.

- Pass Cycles options after `--`, such as `--cycles-device OPTIX` for GPU rendering, and run a Python script with `-P` or `--python <filepath>`.

## Avoid common mistakes

- Share a published `bpy` script under a GPL compliant license, because the GPL applies to scripts that are published, while artwork and `.blend` files created with Blender remain the property of their creator.

- Guard operator calls with `poll()` when running from the Python Console, because many operators expect the 3D Viewport context and fail elsewhere.

- Enable auto execution with `-y` or `--enable-autoexec` only when the blend file is trusted, because auto execution is disabled by default.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Blender on GitHub](https://github.com/blender/blender) for the source code.
- [Blender Python API docs](https://docs.blender.org/api/current/) for the quickstart and the full API reference.
- [Blender Manual command line arguments](https://docs.blender.org/manual/en/latest/advanced/command_line/arguments.html) for every CLI flag.
- [Blender license](https://www.blender.org/about/license/) for the GPL terms and the script licensing rule.

## Alternatives for better results

- Use Blender for offline 3D rendering and Python scripting and use Motion Canvas or Remotion when the output is a code-driven 2D animation rendered to video.
