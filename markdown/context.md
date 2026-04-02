PROJECT CONTEXT: GLASS WING

1. Core Identity

Title: Glass Wing

Genre: High-speed precision action-platformer.

Primary Inspirations:
- Katana ZERO for lethal speed, impact rhythm, and room pressure
- Hollow Knight for traversal precision, atmosphere, and checkpoint pacing
- Celeste for dash-centric challenge readability

2. Current Platform and Stack

Engine: Love2D 11.5

Language: Lua

Environment: macOS + VS Code + terminal run loop

Run Command:
- love --console .

Architecture:
- State-driven flow (menu, cutscene, game, title)
- Entity modules (player, enemy, shard)
- World modules (map, room manager, camera)
- Dialogue and UI modules for narrative delivery and progression

3. Gameplay Identity (What Must Stay True)

Verticality:
- Player climbs through encounter chaining and dash resets

Pop Recoil:
- Dash-kill launches player upward and returns dash availability

Fragility:
- Staying low and static is dangerous; movement should feel urgent

Snappy Control:
- Inputs should feel immediate and readable during high-speed actions

Juice:
- Hit-stop, screenshake, ghost trail, and shard visuals reinforce impact

4. Narrative Identity

World:
- The Drowned Silence, where toxic fog consumed the old world

Player:
- Caelum, a courier/scavenger whose glass wings shatter in the opening

Core Twist:
- Prismatic glass enables survival but also drives the world's collapse

Current Story Coverage in Playable Code:
- Intro cutscene narration
- Elara intro dialogue
- Sentinel encounter and shard loop
- Directional dash unlock and title card beat

5. Current Development State

Implemented:
- Core movement and dash with directional upgrade path
- Basic Sentinel AI with patrol/chase/windup/dash
- Room transitions with fade
- Dialogue typewriter and inventory tracking

In Progress:
- Expanding beyond early Act 1 room set
- Integrating Echo and Memory Core progression into gameplay loop

6. Immediate Priorities

1. Keep all technical planning and docs aligned with Love2D/Lua.
2. Fix content/data mismatches that block room scaling.
3. Add story-driven collectibles and triggers room-by-room.
4. Grow from tutorial slice into full Act 1 progression.
