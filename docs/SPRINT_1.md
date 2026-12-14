# Sprint 1 — First Origin Space

## Goal

Deliver the first local, playable 3D workspace in which a player can create primitive objects, select them, and manipulate them.

## Initial implementation

- Godot 4.x project configuration.
- Procedurally generated Origin Space floor, grid, lighting, and camera.
- Primitive creation: cube, sphere, cylinder.
- Click selection with visual selection feedback.
- Keyboard movement, rotation, scaling, and deletion.
- No network or AI dependency.

## Controls

| Action | Input |
|---|---|
| Create cube | 1 |
| Create sphere | 2 |
| Create cylinder | 3 |
| Select object | Left-click |
| Move camera | WASD |
| Camera vertical movement | Q / E |
| Look around | Hold right mouse button and drag |
| Zoom | Mouse wheel |
| Move selected object | Arrow keys |
| Move selected object vertically | Page Up / Page Down |
| Rotate selected object | R / F |
| Scale selected object | + / - |
| Delete selected object | Delete / Backspace |
| Release mouse capture | Escape |

## Acceptance checklist

- [ ] Project opens in Godot 4.x without parse errors.
- [ ] Origin Space renders with floor, grid, lighting, and camera.
- [ ] All three primitive types can be created.
- [ ] Objects can be selected by clicking.
- [ ] Selected objects can be moved, rotated, and scaled.
- [ ] Selected objects can be deleted.
- [ ] Core workspace operates offline.

## Known limitations

This is a first workspace scaffold, not yet a complete creation system. Objects are runtime-only and are not saved between sessions. Object properties, combination, derivation, and lineage persistence belong to later milestones.
