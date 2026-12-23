# ASTERIA — The Broken Frontier

Asteria is an original, stylized 3D open-world action-adventure project built with **Godot 4.x**.

The game takes place on a fictional island nation after a civil war has weakened the central government. The Laser organization controls six major settlements. Aren, a young survivor who lost his parents during an invasion at age eleven, creates the **Frontier Union** to help communities regain their independence.

The game is about exploration, community, relationships, rebuilding, faction choices and fictional action-adventure encounters.

## Current development target

**Milestone 0 — Brambleford terrain prototype**

- A Godot project configured for the Compatibility renderer.
- A small procedural low-poly terrain test area.
- A generated terrain mesh, water plane, lighting and overview camera.
- Initial world, character, faction and NPC design data.

This first scene is a visual terrain foundation. It is not yet the complete open world, and it does not yet contain a player controller, horse, buildings or NPC behaviour.

## Technology

- **Engine:** Godot 4.x (targeting Godot 4.8)
- **Scripting:** GDScript
- **Renderer:** Compatibility
- **World data:** JSON
- **Version control:** Git + GitHub

## Project layout

```text
Asteria/
├── project.godot
├── scenes/
│   └── world/
├── scripts/
│   └── world/
├── data/
└── docs/
```

## Open the project

1. Install Godot 4.8 standard for Windows.
2. Clone or download this repository.
3. In Godot Project Manager, choose **Import**.
4. Select this folder's `project.godot`.
5. Open the project and press **F6** to run the current scene, or **F5** to run the project.

## Design documents

- [Game design](docs/GAME_DESIGN.md)
- [World map](docs/WORLD_MAP.md)
- [Region data](data/regions.json)
- [Laser leadership](data/laser_bosses.json)
- [Sample NPC profiles](data/npcs.json)

## Development principles

1. Build a small playable slice before expanding to ten regions.
2. Prefer deterministic, affordable game AI for everyday NPC behaviour; reserve optional language-model features for selected dialogue.
3. Keep the game original. Bermuda is a broad inspiration for readable map variety, not something to copy.
4. Test performance on the target PC before increasing terrain density, view distance or NPC counts.
5. Keep design data separate from gameplay scripts where practical.

## Current status

The repository currently contains the initial design and terrain-prototype foundation. Every milestone will be tested in Godot before we call it complete.
