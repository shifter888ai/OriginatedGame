# Originated Game

**An open platform for origination.**  
**Guiding principle:** Create what has never existed.

Originated Game is a creation-first, open 3D sandbox. Its long-term purpose is to let players originate, modify, combine, experiment with, and further originate creations without being limited to a fixed catalogue of developer-defined objects.

The project is being developed prototype-first. Version 0.1 is **The First Origination**: a small, working experience that proves one creation can be used to originate another, with the process preserved in a traceable history.

> The game developers define the extensible creation framework—not the complete catalogue of things players may create.

---

## Project status

**Current milestone:** Sprint 1 — First Origin Space (initial runtime test passed on the developer's Ubuntu desktop).  
**Implementation status:** The Godot 4 project opens and runs; the Origin Space appears, and the user confirmed the initial workspace interactions are working.

| Area | Current status |
|---|---|
| GitHub repository | Created: [shifter888ai/OriginatedGame](https://github.com/shifter888ai/OriginatedGame) |
| Product direction | Agreed |
| Technical architecture | Initial specification prepared |
| Engine | Godot 4.x selected |
| Primary language | GDScript initially |
| Execution | Hybrid: local-first, optional cloud services |
| Development strategy | Prototype-first |
| First playable milestone | Sprint 1 — First Origin Space |
| Code implementation | Initial workspace scaffold committed and runtime-tested on `sprint-1/first-origin-space` |

### Reference material

- [What Does The Ultimate Source Like?](https://awakenology.org/What-does-The-Ultimate-Source-like/) — conceptual reference for game origination, creator/player/NPC roles, open-ended game styles, challenge design, player agency, and the create/enter/exit cycle. See the dedicated reference framework below.

### Decisions established

| Dimension | Decision |
|---|---|
| Game type | Open-ended creation sandbox |
| Primary focus | Creation |
| Creation interface | Visual tools + natural language |
| Environment | 3D |
| Creative freedom | Open; no mandatory creation categories or linear progression |
| Initial creation domain | Everything, approached progressively |
| First-version priority | Maximum creative freedom |
| Engine | Godot 4.x |
| Execution model | Hybrid, with core gameplay local |
| Development target | Working prototype, with extensible architecture developed alongside it |

The initial AI interface is optional. The game must remain useful offline and must support core creation without an AI provider.

---

## 1. Vision and design principles

1. **Universal creation:** The underlying model should support many kinds of creations—objects, materials, organisms, machines, environments, worlds, and future player-defined forms.
2. **Creative freedom:** No mandatory missions, fixed story progression, or predetermined winning condition.
3. **Extensibility:** New properties, capabilities, structures, and behaviors should be definable without adding a hardcoded class for every creation.
4. **Emergence:** Interactions may produce outcomes not explicitly listed as predefined objects. Results should be explainable and traceable to the rules and inputs that produced them.
5. **Further origination:** A creation may become an input or originator for another creation.
6. **Traceable lineage:** Preserve creation provenance, parent relationships, operations, and versions.
7. **Local-first operation:** Rendering, object management, core origination, basic simulation, and local persistence run on the player's computer.
8. **Optional cloud intelligence:** Cloud AI and future online services enhance the experience but are not prerequisites for core gameplay.
9. **Reversibility and reproducibility:** Support undo, versioning, restoration, and repeatable operations where deterministic behavior is possible.
10. **Safety by design:** Player-defined and AI-proposed behaviors run through a controlled system, not unrestricted code execution.

### What Originated Game is—and is not

Originated Game is intended to become a platform for origination, not merely a conventional building game with a fixed collection of tools and objects. The first prototype will necessarily be limited; those prototype limits must not become the conceptual limits of the platform.

Combat, mandatory missions, cryptocurrency/NFT systems, multiplayer, and elaborate civilization simulation are explicitly out of scope for the first prototype.

---

## Reference framework — *What Does The Ultimate Source Like?*

Primary reference: [What Does The Ultimate Source Like?](https://awakenology.org/What-does-The-Ultimate-Source-like/) (YWS, Third Edition, 2020–2022).

This article is a conceptual reference for how games may be originated, structured, entered, experienced, and exited. Its descriptions are treated as source material for design exploration; they are not automatically treated as implemented game rules or independently verified claims about reality.

### Concepts extracted from the reference

1. **Creation through imagination:** A game creator can originate the game environment, props, roles, and conditions rather than selecting only from a fixed catalogue.
2. **Creator, player, and NPC roles:** A creator designs and manages a game; a player enters and plays it; NPCs provide background roles and may be controlled by an AI system. Roles may also be mixed.
3. **Open-ended game forms:** Game styles can vary across fundamental conditions and contrasting possibilities. The examples in the article are illustrative, not a closed genre list.
4. **Game creation and game solving:** The reference distinguishes creating a game from breaking or solving it. Creating establishes the situation or challenge; solving responds to it.
5. **Challenge through constraints and uncertainty:** Restrictions, unknowns, surprises, and complexity can make a game more challenging.
6. **Player agency:** The reference emphasizes the ability to choose whether to participate, leave, or change roles.
7. **Three broad stages:** Creating a game, entering and playing it, and breaking/exiting it.

### Design implications for Originated Game

These concepts suggest capabilities to explore in the platform:

- **Game origination as a first-class creation domain:** A player should be able to originate not only objects inside a game, but also a game itself—its space, time model, rules, roles, entities, relationships, constraints, and objectives (if any).
- **Role system:** Support creator, player, NPC, and mixed roles as configurable role definitions rather than hardcoded character classes.
- **World and rule origination:** Allow creators to define the conditions under which a game operates, including alternative or contradictory rule sets in separate game instances.
- **Challenge configuration:** Make restrictions, uncertainty, surprise, and complexity adjustable design parameters. Do not assume that greater difficulty is always more enjoyable; let creators and players decide.
- **Entry, exit, and role switching:** Treat entering a game, leaving it, and changing roles as explicit player-controlled transitions. Preserve the player's ability to return to the creation workspace.
- **Create / play / resolve cycle:** Keep game creation, participation, and resolution distinguishable, while allowing creators to combine or repeat these stages freely.
- **AI-driven background roles:** NPC behavior may use AI, but it must remain governed by creator-defined permissions and the game's rules. AI must not become an unrestricted authority over the simulation.

### Important boundary

Originated Game should not impose a single worldview, game genre, moral alignment, or fixed purpose. The reference's examples should inspire a flexible origination framework, not become mandatory lore or doctrine. Players should be able to create games with different premises, rules, roles, and interpretations—including games that do not use these concepts.

---

## Hybrid game experience model

Originated Game should support both immediately playable experiences and unrestricted game origination. Players must not be required to create a universe before they can enjoy the platform.

### Three complementary ways to play

1. **Pre-originated universes — ready to play**
   - Provide a varied collection of prepared universes and gameplay experiences.
   - Each may have distinctive environments, entities, rules, interactions, challenges, and styles of play.
   - Players can choose an experience and enter immediately, without learning creation tools.
   - The collection should include genuinely different and unexpected possibilities, not merely cosmetic variations of one formula.

2. **Open Origination — create your own**
   - Provide an open environment where players can originate their own universes and gameplay.
   - Players may define environments, space/time conditions, entities, rules, roles, interactions, objectives, and whether the experience has objectives at all.
   - Do not impose a required genre, template, progression path, or creation skill level.

3. **Hybrid / Remix — start from something and transform it**
   - Let players modify a prepared universe or gameplay experience.
   - Let them combine elements or systems from different experiences where compatible.
   - Let them branch, remix, and publish their own variations without overwriting the original.
   - A remix can become a completely independent origination.

These are complementary entry points, not mandatory progression stages. Players may remain players, become modifiers, or originate from scratch at any time.

### Design principle

**Creation must be an opportunity, never an obligation.** Originated Game must be enjoyable for people who only want to play, while offering extensive creative freedom to people who want to originate.

### Platform ecosystem implication

- Prepared experiences make the platform immediately accessible.
- Independent creators can publish new universes and gameplay experiences.
- Players can discover, experience, rate, and optionally remix community creations.
- Original creators retain attribution and lineage for derivatives.
- The platform should distinguish official starter experiences, community creations, and private/unpublished experiments.

The experience browser should eventually let players discover worlds by meaningful differences in gameplay and universe rules—not just by visual theme.

---

## 2. Core gameplay concept

The basic creative cycle is:

1. **Originate** — create something through direct tools, structured parameters, natural language, or existing creations.
2. **Experiment** — change properties, structures, relationships, and behaviors.
3. **Observe** — inspect the result and its interactions.
4. **Discover** — identify useful, surprising, or emergent outcomes.
5. **Originate further** — use the result as an input to create something else.

Players may create in any domain supported by the current engine. There is no required order in which domains must be unlocked.

### Origin Space

The initial experience opens into an empty 3D creative workspace called **Origin Space**. This is a player's workspace, not a claim that it represents Origin itself.

The workspace should support:

- Free camera navigation.
- Creation and placement of objects.
- Selection and direct manipulation.
- Property inspection and editing.
- Combining and deriving creations.
- Saving, reloading, duplicating, and restoring creations.
- Inspection of origination lineage.

Future versions may support multiple independent worlds, nested universes or dimensions, shared environments, and collaborative creation.

---

## 3. Technical architecture

### Architecture rule

Keep the origination and data model independent of Godot rendering nodes wherever practical. Godot supplies the interactive 3D application; Originated Game supplies the extensible creation model and origination logic.

The first implementation should remain a single Godot application with logical modules and clear interfaces. Do not introduce microservices or separate infrastructure prematurely.

### Seven logical subsystems

| Subsystem | Responsibility |
|---|---|
| Origination Engine | Create, combine, derive, duplicate, modify, and validate creations |
| Structure Engine | Geometry, composition, hierarchy, and visual representation |
| Property Engine | Built-in and custom attributes, types, validation, and modification |
| Behavior Engine | Declarative triggers, conditions, actions, and responses |
| Simulation Engine | Interactions, physics, state changes, and simulation updates |
| Emergence Engine | Detect and record significant outcomes and new possibilities |
| Lineage Engine | Provenance, parent-child relationships, versions, and operation history |

These are logical boundaries, not a requirement to deploy seven separate programs.

### Origin Object Model (OOM)

An **Origin Object** is the common conceptual representation of a creation.

An object definition should support:

| Field | Purpose |
|---|---|
| id | Stable unique identifier |
| name / description | Human-readable identity |
| schema_version | Data-format compatibility |
| definition_version | Revision of the reusable blueprint |
| structure | Geometry and composition |
| properties | Built-in and custom attributes |
| capabilities | Composable functional descriptions |
| behaviors | Declarative behavior definitions |
| relationships | References to other creations |
| origin | Provenance and creation method |

Keep three concepts separate:

- **Object definition:** the reusable blueprint.
- **Object instance:** an occurrence of that definition in a world.
- **Instance state:** the current state of that occurrence.

Changing a definition must not silently overwrite existing instances. Propagation of definition changes must be an explicit operation.

### Extensible properties and capabilities

Initial property value types may include Boolean, integer, floating-point number, string, vector, color, structured data, and references to other creations.

Initial example capability labels may include physical, structural, energy, growth, interaction, and custom. These are examples, not mandatory categories or limits.

A player-created property or capability should be representable as data and should not require a developer to add a new hardcoded object class.

### Origination operations

The initial model should distinguish these operations:

| Operation | Meaning |
|---|---|
| Create | Produce a new definition |
| Modify | Change a definition |
| Duplicate | Produce another instance or copy |
| Combine | Use multiple creations as inputs to originate a new creation |
| Derive | Create a new definition based on an existing one |
| Instantiate | Place a definition into a world |
| Remove | Remove an instance while retaining its history |
| Restore | Restore a previous version or state |

A combination such as **A + B → C** records both parents, the operation, relevant parameters, and the resulting definition. Not every combination must be valid; validation should explain why an operation cannot be completed.

### Behavior and simulation

Begin with a controlled, declarative behavior format:

- Trigger
- Conditions
- Actions
- Parameters
- Execution priority

Do not execute unrestricted AI-generated source code. Use a restricted interpreter or similarly controlled mechanism for custom behavior. Keep behavior definitions separate from Godot physics. Use Godot's physics for initial spatial interactions, and record significant state changes.

Deterministic behavior should be supported where practical. Reproducibility claims must include the relevant initial state, operation sequence, rule versions, and simulation settings.

### Emergence

The Emergence Engine initially records significant outcomes and their inputs. It should not label arbitrary randomness as emergence. Each recorded result should be traceable to the creations, rules, and interactions involved.

---

## 4. AI and hybrid execution

### AI is an assistant, not the simulation authority

Proposed flow:

**Player Input → AI Adapter → Creation Proposal → Validation → Player Approval → Origination Engine**

AI may interpret descriptions, propose structured definitions, suggest modifications, identify interesting interactions, and explain results.

AI must not silently modify the world or directly execute arbitrary code.

The provider interface should be modular and support local and cloud models. Start with a mock provider to test the request/response contract before connecting a real model.

### Local responsibilities

- 3D rendering and interface.
- Object definitions and instances.
- Creation and combination operations.
- Property management.
- Basic simulation and behavior execution.
- Lineage tracking.
- Local save/load.

### Optional external responsibilities

- AI interpretation and generation.
- Future sharing, collaboration, and synchronization.
- Optional remote storage.

Core gameplay must continue when disconnected from the internet.

---

## 5. Initial technology choices

| Component | Initial choice |
|---|---|
| 3D engine | Godot 4.x |
| Main language | GDScript |
| Data interchange | JSON |
| Runtime object model | Engine-independent data structures where practical |
| 3D representation | Godot Node3D / mesh resources |
| Basic physics | Godot Physics |
| Custom behavior | Controlled declarative interpreter |
| Persistence | SQLite, introduced when persistence work begins |
| AI | Provider-independent adapter; mock provider first |
| Version control | Git |
| Repository hosting | GitHub |

Avoid unnecessary containers, servers, microservices, and cloud infrastructure in version 0.1.

Godot is selected for the prototype because it is open source and supports rapid experimentation. The core data model should avoid unnecessary coupling to Godot so that future technology choices remain possible.

---

## 6. Proposed repository structure

Create directories as their implementation begins; do not create empty placeholder modules simply to match the full future tree.

    OriginatedGame/
    ├── project.godot
    ├── README.md
    ├── LICENSE
    ├── .gitignore
    ├── docs/
    │   ├── VISION.md
    │   ├── TECHNICAL_SPEC.md
    │   ├── ARCHITECTURE.md
    │   ├── ORIGIN_OBJECT_MODEL.md
    │   ├── ROADMAP.md
    │   └── DECISIONS/
    ├── scenes/
    │   ├── main/
    │   ├── world/
    │   ├── objects/
    │   └── ui/
    ├── scripts/
    │   ├── core/
    │   ├── origination/
    │   ├── objects/
    │   ├── structure/
    │   ├── behavior/
    │   ├── simulation/
    │   ├── emergence/
    │   ├── lineage/
    │   ├── ai/
    │   ├── persistence/
    │   └── ui/
    ├── data/
    │   ├── schemas/
    │   ├── examples/
    │   └── templates/
    ├── assets/
    │   ├── materials/
    │   ├── models/
    │   ├── textures/
    │   └── icons/
    ├── tests/
    │   ├── unit/
    │   ├── integration/
    │   └── acceptance/
    └── tools/
        ├── validate_data.gd
        └── export_creations.gd

Repository conventions:

- **docs/** is the authoritative design documentation.
- **scenes/** contains Godot scenes.
- **scripts/** contains application and engine logic.
- **data/** contains schemas, examples, and reusable definitions.
- **assets/** contains visual resources.
- **tests/** verifies the behavior of the creation system.

---

## 7. Development roadmap

The project is prototype-first. Build a usable vertical slice early and expand it incrementally.

| Phase | Scope | Completion evidence |
|---|---|---|
| 0. Specification | Vision, object model, architecture, scope | Design decisions documented |
| 1. 3D workspace | Origin Space, camera, selection, transforms, primitive creation | Playable 3D sandbox |
| 2. Object model | Definitions, instances, custom properties, IDs, serialization | Objects can be defined, edited, saved as data, and reconstructed |
| 3. Origination | Create, combine, derive, modify, lineage, versioning | A + B → C with provenance |
| 4. Behavior and simulation | Declarative rules, conditions, actions, interactions | A creation responds to another through a defined rule |
| 5. Persistence | SQLite, world state, definitions, lineage, restoration | Experiment survives application restart |
| 6. AI integration | Provider interface, mock provider, validation, approval, real provider | Natural-language proposal becomes an editable creation |
| 7. Prototype testing | Acceptance tests, reliability, refinement | Version 0.1 acceptance criteria pass |

### Phase 1 — 3D workspace

1. Create the Godot project and main 3D scene.
2. Build Origin Space.
3. Implement camera movement and zoom.
4. Add object selection.
5. Add move, rotate, and scale controls.
6. Add sphere, cube, and cylinder creation.

### Phase 2 — Origin Object Model

1. Implement object definitions and instances.
2. Add extensible custom properties.
3. Add stable unique identifiers.
4. Add JSON serialization and validation.
5. Connect the property inspector.

### Phase 3 — Origination Engine

1. Implement creation and modification.
2. Implement combination and derivation.
3. Record parent relationships and operations.
4. Add definition versioning.
5. Add undo/restore support.

### Phase 4 — Behavior and experimentation

1. Define declarative behavior data.
2. Implement conditions and actions.
3. Detect basic object interactions.
4. Record simulation results.
5. Add basic emergence event recording.

### Phase 5 — Persistence

1. Integrate SQLite.
2. Save world state and object definitions.
3. Save lineage and operation history.
4. Restore worlds.
5. Test repeated and interrupted saves.

### Phase 6 — AI integration

1. Define a provider-independent interface.
2. Implement a mock provider.
3. Define structured creation proposals.
4. Validate proposals.
5. Require player approval.
6. Connect one local or cloud provider.

### Phase 7 — Testing and refinement

Test creation, custom properties, combination, modification, further origination, lineage, save/reload, offline operation, and invalid definitions.

---

## 8. Sprint 1 — First Origin Space

**First implementation target:** a working 3D creative workspace.

- [x] Install and configure Godot 4.x.
- [x] Create the initial Godot project in this repository.
- [x] Create project.godot and the main scene.
- [x] Build the Origin Space 3D environment.
- [x] Implement free camera movement and zoom.
- [x] Implement object creation: sphere, cube, and cylinder.
- [x] Implement object selection.
- [x] Implement move, rotate, and scale.
- [x] Produce and run the first playable build.

**Sprint 1 acceptance:** Initial desktop smoke test passed on the user's Ubuntu X399 system: Godot 4 opened the project, the 3D workspace appeared, and the user confirmed the requested initial interactions worked. This is an initial user-reported runtime verification, not yet a comprehensive automated acceptance suite.

Do not implement AI, complex simulation, or a database prematurely. The first workspace should be useful without internet access.

---

## 9. Version 0.1 — The First Origination

The first major prototype must prove the core origination cycle.

A player should be able to:

1. Open an empty Origin Space.
2. Create at least two independent objects.
3. Define custom properties for both.
4. Combine them into a third creation.
5. Inspect the new creation's structure and properties.
6. Modify the third creation.
7. Use it to originate a fourth creation.
8. Inspect the complete lineage.
9. Save the world.
10. Restart the application and restore the world correctly.
11. Perform core operations without internet access.

### Main acceptance test

A player creates A and B, combines them to originate C, modifies C, and uses C to originate D. The game preserves the creation history and allows the player to inspect and reproduce the process.

Initial performance target: a responsive desktop prototype with hundreds of simple active object instances on the target development computer. This is a test target, not a guaranteed performance specification.

---

## 10. Future expansion

The architecture should leave room for, but version 0.1 does not need to implement:

- Custom materials and complex physical properties.
- Living organisms and biological systems.
- Intelligent organisms and cognitive behaviors.
- Machines and technologies.
- Environments and ecosystems.
- Planets and universes.
- Player-defined dimensions and systems.
- Advanced emergent behavior.
- Multiplayer and collaborative origination.
- Shared creation libraries.

The first prototype's limitations must not be mistaken for the long-term limits of Originated Game.

---

## 11. Progress log

### 2026-12-14 — Project foundation

**Completed**
- GitHub repository created: shifter888ai/OriginatedGame.
- Product direction agreed: open 3D sandbox focused on creation.
- Visual and natural-language creation interfaces selected.
- Initial creation domain set to everything.
- Maximum creative freedom selected as the first-version priority.
- Godot 4.x selected as the engine.
- Hybrid local/cloud execution selected.
- Prototype-first development strategy selected.
- Initial technical architecture, repository structure, roadmap, and Sprint 1 plan prepared.
- README established as the ongoing project overview and progress record.

**Current status**
- Design and planning: initial baseline established.
- Godot project implementation: initial workspace scaffold committed and opened successfully in Godot 4.
- Sprint 1: initial runtime smoke test passed; broader acceptance testing and polish remain.

### 2026-12-14 — Sprint 1 implementation started

**Committed to `sprint-1/first-origin-space`**
- Added the initial Godot 4.x project configuration.
- Added the Origin Space scene and a procedural 3D workspace scaffold.
- Added camera navigation, primitive creation, click selection, and keyboard transforms/deletion.
- Added `docs/SPRINT_1.md` with controls, scope, acceptance checklist, and known limitations.
- Added a Godot `.gitignore`.
- Applied a typed-material fix to the selection-highlight code during review.

**Runtime verification — user-reported, 2026-12-14**
- Cloned the public repository branch successfully on Ubuntu.
- Installed/launched Godot 4 and opened `project.godot` in the editor.
- User confirmed the project opened, the 3D workspace appeared, and the initial interactions worked.
- Save/load is intentionally not part of this first workspace scaffold.

**Still outstanding**
- Broader acceptance testing, edge cases, and interaction polish.
- Automated tests and repeatable verification notes.

### 2026-12-14 — First runtime test passed

**Verified by user on Ubuntu / X399 desktop**
- Repository cloned successfully after changing visibility to public.
- Godot 4 opened the project successfully.
- User confirmed the workspace and initial controls were working.

This is a successful first smoke test. It does not yet establish full Sprint 1 acceptance across all edge cases or platforms.

### 2026-12-18 — Hybrid game experience model

- Established three complementary ways to experience the platform: pre-originated universes, open origination, and hybrid/remix.
- Recorded that players must be able to enjoy ready-to-play experiences without creating anything.
- Added implications for community publishing, remixing, attribution, and creation lineage.

### 2026-12-18 — Added game-origination reference

- Added YWS's [What Does The Ultimate Source Like?](https://awakenology.org/What-does-The-Ultimate-Source-like/) as a core conceptual reference.
- Extracted design concepts covering imagination-led game creation, creator/player/NPC roles, open-ended game forms, creation and solving, challenge factors, player agency, and the create/enter/exit stages.
- Documented potential game-system implications while keeping reference concepts distinct from implemented features and avoiding a single mandatory worldview.

### Ongoing progress update policy

Update this README as the project advances. Keep the project status, current milestone, decisions, roadmap checklists, acceptance results, and dated progress log accurate. Distinguish planned work from implemented and tested work. Never mark a task complete until the corresponding result has been verified.

---

## 12. Guiding principle

**Originated Game is not about creating everything that already exists. It is about enabling the origination of things that have never existed before.**

Build the framework so it can grow beyond what its original developers can imagine today.
