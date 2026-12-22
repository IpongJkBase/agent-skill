# Godot

## Source and install

- Get Godot from https://github.com/godotengine/godot. The engine is MIT licensed and the license terms do not apply to content or games created with it.

- Download the current stable build from https://godotengine.org/download. Desktop builds ship as a ZIP containing a single self-contained executable, with no installer and no account needed.

- Use Godot when a project needs a multi-platform 2D or 3D game engine with a scene tree, a built-in editor, and GDScript, and when the same project must export to desktop, mobile, and web.

## Understand a project

- Keep a project in one folder that contains a `project.godot` file. That file is plaintext and stores the main scene path, so it can be edited directly or through Project Settings.

- Treat the project root as `res://`. Scenes and scripts live under it, and larger projects add folders for scenes and scripts while small projects keep them in the root.

- Save scenes as `.tscn` files. A scene is a tree of nodes with exactly one root node, and it can be instanced as a child node inside other scenes.

## Build a first scene

- Start from an empty scene and add a root node for the kind of scene wanted. The 2D Scene button adds a `Node2D`, the 3D Scene button adds a `Node3D`, and the User Interface button adds a `Control`.

- Add a `Label` node, change its `Text` property in the Inspector to `Hello World`, save the scene as `label.tscn`, and run it with Run Current Scene (`F6`). Set it as the main scene and run the whole project with Run Project (`F5`).

- Compose characters from a root plus children, such as a `CharacterBody2D` root with `Sprite2D`, `Camera2D`, and `CollisionShape2D` children.

## Write GDScript

- Write GDScript as an indentation-based language similar to Python but entirely independent from Python. A script file is a class.

```gdscript
extends Node2D
@export var rotation_speed: float = 1

func _ready():
    rotation = 0

func _process(delta: float):
    rotation -= rotation_speed * delta
```

- Put setup in `_ready()`, which runs when a node enters the scene tree, and put per-frame logic in `_process(delta)`, which runs every frame.

- Declare typed variables with `var`, constants with `const`, and functions with `func`, and expose a property to the Inspector with `@export`.

- Connect signals in code, such as a `Timer` timeout, inside `_ready()` before the game starts.

## Run headless and export from the CLI

- Run the editor or a project from the command line with the flags documented in the Command Line Tutorial at https://docs.godotengine.org/en/stable/tutorials/editor/command_line_tutorial.html.

- Run a project without a window with `--headless`, which enables headless display and a dummy audio driver, and point at a project with `--path <directory>` where the directory contains a `project.godot` file.

- Run one script with `--script <script>` where the path is relative to the project as `res://...` or an absolute filesystem path, and check a script for errors only with `--check-only`.

- Export a release build with `--export-release <preset> <path>`, where the preset name matches one defined in `export_presets.cfg` and the path includes the output filename. Use `--export-debug` for a debug build and `--export-pack` for a game pack only.

- Import resources and quit with `--import`, and open the editor instead of running the game with `--editor`.

## Avoid common mistakes

- Install the export templates before exporting, because they are a separate download from the editor and an export without them fails.

- Create the export output directory before exporting, because the exporter does not create it.

- Spell CLI flags exactly as documented, because unknown arguments have no effect and the engine does not warn about a typo.

- Run the macOS binary at `Godot.app/Contents/MacOS/Godot` followed by the arguments, not the `.app` bundle itself.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Godot on GitHub](https://github.com/godotengine/godot) for the engine source.
- [Godot docs](https://docs.godotengine.org/en/stable/) for the getting started guide, the GDScript reference, and the command line tutorial.
- [Godot download](https://godotengine.org/download) for the current stable builds.

## Alternatives for better results

- Use Godot for a complete game with an editor, scenes, and exports and use Three.js or Babylon.js when the target is a 3D scene inside a web page rather than a standalone game.
