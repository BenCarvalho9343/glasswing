# Glass Wing - Research and Design Document (Love2D/Lua)

## 1. Project Overview

Title: Glass Wing

Genre: High-speed precision action-platformer

Platform: Desktop (Love2D runtime)

Target Environment: macOS + VS Code + terminal-based Love2D execution

Development Style: Lightweight modular Lua architecture with story-first iteration

### Foundation
- Love2D is the rendering and runtime layer.
- Lua modules define game systems by responsibility.
- Feel-first development: movement/combat readability before content scale.

## 2. Design Pillars

1. Vertical chain momentum
- Combat and traversal should naturally convert success into upward movement.

2. Pop recoil reward
- Successful dash kill should launch the player and refresh options.

3. Fragility and urgency
- The world pressure should encourage movement and risk management.

4. Immediate control response
- Inputs should not feel buffered by sluggish acceleration.

5. Impact feedback
- Hit-stop, camera shake, and shard visuals communicate force and rhythm.

## 3. Technical Architecture (Current Direction)

### Runtime
- Love2D callbacks from main.lua
- Window and runtime config in conf.lua

### State Flow
- menu -> cutscene -> game -> title -> game

### Systems
- Entities: player, enemy, shard
- World: map loading, room transitions, camera behavior
- Narrative: dialogue engine and dialogue data tables
- UI: fonts and inventory

### Data and Content
- Room maps under assets/maps
- Room transition graph in room manager
- Dialogue and trigger-based progression in state/game logic

## 4. Mechanics Snapshot

### Movement
- Grounded jump plus coyote-time safety window
- Dash state with short fixed duration
- Unlock path for directional dash

### Combat
- Enemy state flow (patrol/chase/windup/dash)
- Dash overlap kill condition
- Upward recoil and dash reset on successful kill

### Feedback
- Camera shake for major impacts
- Ghost trail during dash
- Floating shard pickups for progression loop

## 5. Narrative Integration Strategy

### Current in-game beats
- Opening world framing cutscene
- Elara intro and shard guidance
- First upgrade beat leading into title reveal

### Next narrative systems to implement
- Echo collectible type with playback and archive
- Memory Core collectible with long-arc payoff
- Elara follow-up conversations tied to progression milestones

## 6. Room and Progression Strategy

### Current
- Two connected rooms with fade transition system in place

### Next
- Expand to full Act 1 room chain described in story planning docs
- Attach authored encounter patterns to each new room
- Ensure map layer naming and object conventions are standardized

## 7. Production Guidance

1. Keep docs synchronized with the Love2D/Lua codebase.
2. Ship in playable slices: room + encounter + trigger + dialogue.
3. Validate each milestone by launching with love --console .
4. Prefer data-driven room and event definitions to reduce hardcoding as scope grows.

## 8. Risks and Mitigations

Risk: Planning drift between narrative docs and runtime architecture.
Mitigation: Maintain one technical source of truth for Lua/Love2D systems.

Risk: Room scaling breaks due to inconsistent map conventions.
Mitigation: Define and enforce required layer/object names for every new map.

Risk: Story pacing stalls if systems are built without content hooks.
Mitigation: Tie each new mechanic to a concrete story beat and room event.
