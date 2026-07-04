# Godot Template

A starter Godot 4.6 project with an opinionated folder layout for 2D/3D projects.

## Structure

```
Main.tscn              # entry point, instances a scene from src/levels/
project.godot           # engine config, autoloads

src/
├── autoload/            # singletons registered in project.godot [autoload]
├── environment/          # reusable world environment / lighting setups
├── levels/               # playable scenes, one subfolder per level
│   └── template/          # example levels (test_3d_cube, test_2d_square)
├── objects/               # reusable node prefabs (scene + script colocated)
│   └── camera/             # movable fly cameras (2d/, 3d/)
└── ui/                    # UI scenes and scripts

assets/                  # imported content only — no code
├── textures/
├── models/
├── audio/
└── fonts/

shaders/                 # hand-written shader code, not project-specific
├── shaders/               # .gdshader files
└── materials/             # .tres materials built from those shaders
```

**Rule of thumb:** `assets/` holds imported binary content (textures, models,
audio, fonts) — never code. Shared/generic shaders and materials live in
`shaders/`. An object's own shader (specific to that object only) stays
colocated with the object under `src/objects/.../script/`.

## Cameras

Two reusable fly cameras live under `src/objects/camera/`:

- **3D** (`camera/3d/fly_camera.tscn`) — WASD moves on the X/Z plane, Q/E move
  straight up/down, mouse-look while the mouse is captured (click to capture,
  Esc to release).
- **2D** (`camera/2d/fly_camera_2d.tscn`) — WASD pans, Q/E zoom in/out.

Bindings are hardcoded key checks in each script (`fly_camera.gd`,
`fly_camera_2d.gd`) — edit them directly if you want different keys.

## Autoloads

`src/autoload/event_bus.gd` is registered as the `EventBus` singleton — add
project-wide signals there for decoupled cross-scene communication.

## Adding a new level

1. Create a folder under `src/levels/` and a `.tscn` inside it.
2. Instance whatever `src/objects/` prefabs and a camera from
   `src/objects/camera/` that the level needs.
3. Point `run/main_scene` in `project.godot` (or `Main.tscn`'s ext_resource)
   at the new level to try it.
