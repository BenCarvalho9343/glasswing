GLASS WING - Technical Specifications (Love2D/Lua)

1. Runtime and Window

Engine: Love2D 11.5

Window Target:
- Width: 1280
- Height: 720
- Resizable: false

Source of truth: conf.lua

2. Performance and Update Model

Update Loop:
- Uses Love2D callbacks: love.load, love.update(dt), love.draw, love.keypressed

Performance Goal:
- Stable frame pacing during dash, enemy collisions, camera shake, and shard spawning

Timing Rule:
- Movement and gameplay calculations should scale with dt where appropriate

3. Core Gameplay Specs

Player:
- Jump with coyote time support
- Dash state with cooldown/reset behavior
- Directional dash enabled by upgrade progression

Enemy:
- Sentinel-like AI with patrol/chase/windup/dash/cooldown states
- Telegraph before charge behavior for fair reaction windows

Combat Interaction:
- Dash overlap kills enemy
- Successful dash kill triggers upward recoil + dash refresh

4. World and Content Specs

Map Format:
- Tiled Lua exports under assets/maps

Collision:
- Tile collision integrated through bump world in map loader

Rooms:
- Room graph and exits controlled by room manager
- Transition effect: fade out/in with spawnpoint handoff

Map Convention Requirement:
- Room tile and object layer naming must match loader expectations

5. Narrative and UI Specs

Dialogue:
- Typewriter effect in dialogue engine
- Speaker-tag styling (including echo voice styling)

Inventory:
- Tracks shard count and wing upgrades

Story Trigger Pattern:
- Progression events are condition-driven in game state (location, shard count, flags)

6. Audio Strategy

Current Approach:
- Mechanics and narrative flow first

Planned Hookup:
- Add SFX and music once movement, encounters, and story triggers are stable

7. Development Workflow

Run Command:
- love --console .

Milestone Rule:
- Each milestone should be playable end-to-end before broadening scope

Documentation Rule:
- Technical docs must remain aligned with Love2D/Lua implementation
