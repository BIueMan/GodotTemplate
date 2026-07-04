# CLAUDE.md

Guidance for Claude Code when working in this repo. This is a Godot 4.6
project template — the whole point is a consistent, opinionated structure.
Stick to it even when a shortcut seems easier.

## Folder structure — do not deviate

```
Main.tscn                # entry point, instances a scene from src/levels/
project.godot            # engine config, autoloads

src/
├── autoload/             # singletons registered in project.godot [autoload]
├── environment/           # reusable world environment / lighting setups
├── levels/                # playable scenes — see "Levels vs objects" below
│   └── template/           # example levels (test_3d_cube, test_2d_square)
├── objects/                # reusable node prefabs (scene + script colocated)
│   └── camera/              # movable fly cameras (2d/, 3d/)
└── ui/                     # UI scenes and scripts

assets/                  # imported content ONLY — never code
├── textures/
├── models/
├── audio/
└── fonts/

shaders/                 # hand-written, project-wide shader code
├── shaders/               # .gdshader files
└── materials/             # .tres materials built from those shaders
```

## Levels vs objects — the core rule

**Objects** (`src/objects/`) are the reusable building blocks: a camera, a
building, a pickup, an enemy. Each object is a self-contained `.tscn` +
script.

**Levels** (`src/levels/`) are compositions. A level's job is to instance
objects and arrange them — it should not invent new geometry, meshes, or
one-off nodes inline. If a level needs a "thing" (a mesh, a UI element, a
piece of logic), that thing belongs in `src/objects/` (or `src/ui/`) as its
own scene, then gets instanced into the level.

- Wrong: adding a `MeshInstance3D` with an inline `BoxMesh` directly under
  the level's root node.
- Right: create `src/objects/<name>/<name>.tscn` with that mesh, then
  `instance=ExtResource(...)` it into the level.

This keeps objects reusable and testable in isolation, and keeps levels thin
— a level file should read like a list of "what's in this scene", not a mix
of composition and one-off implementation.

> Note: the current example levels (`test_3d_cube.tscn`, `test_2d_square.tscn`)
> build their cube/square directly inline and don't yet follow this rule —
> that was an earlier simplification. Don't copy that pattern for new levels;
> flag it if asked to clean up the examples.

## Scripts live next to their scene

Every object's script goes in a `script/` subfolder directly inside that
object's own folder — never in a shared top-level `scripts/` folder:

```
src/objects/camera/3d/
├── fly_camera.tscn
└── script/
    └── fly_camera.gd
```

The script is only ever relevant to the scene it's attached to, so it stays
physically colocated with it. This applies to every new object, level, and
UI scene — always add a `script/` subdir next to the `.tscn`, don't create a
parallel `scripts/` tree elsewhere.

## assets/ vs shaders/ vs objects

- `assets/` is imported binary content only (textures, models, audio, fonts)
  — never GDScript, never `.gdshader` files.
- `shaders/shaders/` and `shaders/materials/` are for **generic, reusable**
  shaders/materials used across multiple unrelated objects (outline, toon
  shading, post-processing).
- A shader that only makes sense for one specific object stays colocated
  with that object's own `script/` folder, not in `shaders/`.

## Autoloads

`src/autoload/` holds singletons registered in `project.godot`'s
`[autoload]` section (e.g. `event_bus.gd`). Only add an autoload for truly
global, cross-scene state or signals — not for level- or object-scoped
logic, which belongs on the relevant node instead.

## General

- GDScript indentation in this project is 2 spaces (see `.editorconfig`).
- Godot sidecar files (`*.uid`, `*.import`, `*.translation`, `*.remap`) and
  `.godot/` are gitignored and regenerate automatically — never hand-edit or
  commit them.
- Keep new levels and objects minimal and consistent with the existing
  `test_3d_cube` / `test_2d_square` / `fly_camera` examples in naming and
  layout, aside from the inline-geometry issue noted above.
