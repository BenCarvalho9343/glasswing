GLASS WING - Technical Master Plan (Love2D/Lua)

1. Project Philosophy

Engine Direction: Love2D + Lua only.

Workflow: VS Code + Terminal + love --console .

Architecture: State-based game flow plus modular Lua files for entities, world systems, dialogue, and UI.

Current Design Priority: Keep movement and combat feel sharp first, then scale content room-by-room.

2. macOS Development Setup

Prerequisites:
- Love2D 11.5 installed and available as love command
- VS Code workspace opened at project root

Run loop:

# From project root
love --console .

3. Core Runtime Structure

Root:
- main.lua            # Love callbacks entry point
- conf.lua            # Window config

Source:
- src/stateManager.lua
- src/states/menu.lua
- src/states/cutscene.lua
- src/states/game.lua
- src/states/title.lua

Gameplay:
- src/entities/player.lua
- src/entities/enemy.lua
- src/entities/shard.lua
- src/world/map.lua
- src/world/roomManager.lua
- src/world/camera.lua

Narrative/UI:
- src/dialogue/dialogueEngine.lua
- src/dialogue/dialogues.lua
- src/ui/fonts.lua
- src/ui/inventory.lua

4. Development Roadmap (Love2D)

Phase 1: Core Feel Lock
- Validate constant horizontal control, coyote time, and dash readability
- Remove debug prints and ensure deterministic dash behavior
- Keep dash reset on enemy kill tuned for vertical chain flow

Phase 2: Room Expansion (Act 1)
- Expand from room1-room2 into planned Gilded Gardens room set
- Add room-specific enemy placement and encounter pacing
- Add transition polish and room intro beats

Phase 3: Story Systems
- Add Echo collectible type and playback library
- Add Memory Core collectible and progression tracking
- Add Elara follow-up conversations tied to shard/core milestones

Phase 4: Combat/Traversal Growth
- Add new enemy variants (faster Sentinels, tougher guards, early Consumed)
- Add additional movement upgrades after directional dash
- Tune camera, hit-stop, and shard feedback against encounter density

Phase 5: Act 2 Foundations
- Implement Foundry rooms and visual tone shift
- Seed multi-echo chain and mid-game lore reveal
- Build vertical ascent shaft prototype for transition to later acts

5. Technical Targets

Performance:
- Maintain stable frame pacing while dashing, spawning shards, and camera shaking

Collision:
- Keep player movement in bump world
- Keep map layer naming consistent across room files so colliders load reliably

State safety:
- Preserve data across state transitions where intended (inventory/upgrades/tutorial flags)

Content scalability:
- Prefer data-driven room definitions in room manager (map path, exits, spawn rules, enemy table)

6. Practical Rules for Ongoing Development

- Story docs and code docs should describe Love2D/Lua, not web canvas tooling.
- New systems should land as playable slices (code + map + dialogue trigger), not isolated stubs.
- Every room addition should include at least one authored gameplay beat (combat, traversal, or narrative).
- Commit in small milestones after a playable checkpoint is verified with love --console .
