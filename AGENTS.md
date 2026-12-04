# AGENTS.md

Godot 4.7 2D top-down survival prototype (GL Compatibility renderer, Jolt physics). Very early stage: only a character and start menu exist.

## Commands

- Open the editor: `godot --path . --editor`
- Run the current entry scene explicitly: `godot --path . res://escenas/main_scene.tscn`
- Reimport/validate project after adding assets: `godot --headless --path . --editor --quit`
- Parse-check one script: `godot --headless --path . --check-only --script <path>`
- There are no tests, lint, formatter, or CI. `--check-only` and headless editor import are the only automated checks.

## Gotchas

- `project.godot` has **no main scene configured**. Bare `godot --path .` fails with "no main scene defined"; always pass a scene path or set the main scene in the editor.
- `escenas/main_scene.tscn` only instantiates the exported start menu; it does not wire up gameplay yet.
- Input actions are custom Spanish names in `project.godot`: `izquierda`, `derecha`, `arriba`, `abajo` (arrows + WASD). Use these, not built-in `ui_*` actions.
- Names are Spanish throughout (`codigo/`, `escenas/`, node names, inputs). Match that style for new files and nodes.
- The menu path contains an accent: `escenas/gui_y_menús/`. Quote it in shell commands.
- `.uid` files next to scripts/resources are tracked and referenced by scenes. Keep them; don't hand-write or delete them—let Godot generate them.
- `.godot/` is generated and ignored; never edit or commit it.
- `addons/` is vendored third-party code (Phantom Camera, Godot Git). Phantom Camera registers the `PhantomCameraManager` autoload; don't modify addons for project changes.

## Layout

- `codigo/` — GDScript (`main_scene.gd`, `jugador/personaje.gd`)
- `escenas/` — scene files (`main_scene.tscn`, `personaje.tscn`, `gui_y_menús/menu_de_inicio.tscn`)
- `recursos/` — future `sprites/` and `audio/` (currently empty)
