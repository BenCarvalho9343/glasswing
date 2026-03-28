# GlassWing - Research & Design Document

## 1. Project Overview

**Title:** Glass Wing  
**Genre:** High-Speed Precision Action-Platformer  
**Platform:** Web (HTML5 Canvas + Vanilla JavaScript)  
**Target Environment:** MacBook + VS Code + Vite + Chrome/Safari  
**Development Style:** Engine-less, Pure Code with Custom Class-Based Architecture  

### Philosophical Foundation
- **No Heavy Engines**: Pure JavaScript, no Unity/Phaser dependencies
- **Immediate Visual Feedback**: Hot-reload via Vite on every save
- **OOP Architecture**: Every game object (Player, Enemy, Camera, Particle) is self-contained class
- **Feel-First Design**: Movement and combat feedback take priority over feature completeness

---

## 2. Game Design Pillars

### 2.1 "Game Feel" (The Secret Sauce)

Five core feelings define Glass Wing's identity:

1. **Verticality**: Unlike traditional platformers, the player climbs by chain-killing enemies in the air. Success = upward momentum.
2. **The Pop Recoil**: On a successful dash-kill, the player launches upward (vy = -12) and dash resets immediately. This creates a "bouncing" sensation.
3. **Fragility**: The protagonist's wings are glass—staying grounded in The Corrupt fog is a death sentence. The game rewards airtime.
4. **Zero Latency**: Movement must be "snappy"—reaching max speed in 1 frame (no acceleration sliding). Instant response.
5. **Juice**: Heavy use of Hit-Stop (3-5 frame freezes on impact) and screenshake create visceral, satisfying combat.

### 2.2 Inspirations (Pillar Sources)

- **Katana ZERO**: One-hit lethality, room-clearing speed, time-slow mechanics, narrative shock twists
- **Hollow Knight**: Pogo movement (striking downward to bounce), atmospheric silhouette art, tight precision platforming
- **Celeste**: Dash-reset mechanics, screen-by-screen challenge design, respawn-on-failure gameplay

---

## 3. Technical Architecture

### 3.1 Tech Stack
- **Language**: Vanilla JavaScript (ES6 Classes)
- **Rendering**: HTML5 Canvas API (2D context)
- **Build Tool**: Vite (for hot-reload development)
- **Physics**: Custom AABB collision detection
- **State Management**: State Machine pattern (IDLE, DASH, RECOIL, etc.)
- **Time Scaling**: Delta Time (dt) for 60Hz/120Hz MacBook compatibility

### 3.2 Planned File Structure
```
/src
├── main.js          # Game Loop, Canvas Init, Global State
├── Input.js         # Keyboard Listeners & Input Buffering
├── Camera.js        # Smooth Following & Screenshake
├── Player.js        # Physics, Dashing, State Machine
├── Enemy.js         # AI, Hitboxes, Respawn Logic
├── Particles.js     # Glass Shards & Visual Effects
├── Level.js         # Tilemap Data & Collision Grid
└── UI.js            # Dialogue Boxes & HUD
```

### 3.3 Core Mathematical Formulas

**AABB Collision Detection** (Is-Touching Check):
```javascript
if (rect1.x < rect2.x + rect2.w &&
    rect1.x + rect1.w > rect2.x &&
    rect1.y < rect2.y + rect2.h &&
    rect1.h + rect1.y > rect2.y) {
    // HIT!
}
```

**Delta Time Scaling** (Frame-Rate Independence):
```javascript
this.x += this.vx * dt;
```
Ensures consistent movement on 60Hz or 120Hz displays.

**Screen Shake Decay** (Smooth Fade-Out):
```javascript
this.shakeIntensity *= 0.9;
```
Starts violent, fades smoothly.

---

## 4. Gameplay Mechanics

### 4.1 Player Movement System

**Core Stats:**
- Horizontal Speed: Constant Velocity (instant acceleration, no sliding)
- Jump: Variable (reduced height if released early)
- Dash: 1200 px/s in direction of input, duration = fixed frame count (a few seconds)
- Coyote Time: 6-frame grace period after walking off a ledge
- Input Buffer: Jump presses registered 0.1s before landing

**State Machine:**
- `IDLE`: Standing/falling, normal jump available
- `DASH`: Fast directional movement, no gravity, seeking enemies
- `RECOIL`: Launched upward (vy = -12) after hitting enemy, dash resets

### 4.2 Combat System

**Hit Detection:**
- Dash intersects Enemy → checkHit() triggered
- Player state changes to RECOIL
- Player launches upward, dash resets (recharges instantly)
- Game freezes for 3 frames (Hit-Stop)
- Screenshake triggers for visual feedback

**Enemy Behavior:**
- AI patrols or follows player
- Dies on single hit during player's dash
- Drops Glass Shards (particles) on death
- **Respawn Logic**: All enemies respawn at save benches (checkpoints), like Hollow Knight

**Time-Slow Ability:**
- Unlockable power acquired reasonably early in the game
- Separate mechanic with independent cooldown/duration
- Allows player to slow down gameplay for precision navigation or combat advantage

**Parry System:**
- Separate from dashing, requires precise timing to execute
- Defensive mechanic (timing and execution details to be defined during development)

### 4.3 Visual Feedback Systems

**Hit-Stop:** 3-5 frame freeze on impact for weight/impact sensation.

**Screenshake:** Camera offset via shake(intensity) function; decays smoothly.

**Glass Shards Particle System:**
- Individual gravity, rotation, opacity decay
- Spawned on enemy death
- Contributes to "glass-shattering" aesthetic

**Ghost Trail:** During dash, spawn shadow of player every 2 frames that fades out.

### 4.4 Environment Interaction

**Tilemap System:**
- 0: Air (passable)
- 1: Solid (collision)
- 2: Hazard (The Fog—player can survive for a limited time before taking gradual damage)

**Fog Mechanics:**
- Player has a grace period before damage begins
- After grace period, takes damage over time
- Encourages constant mobility and vertical movement upward

**Parallax Scrolling:**
- 3 background layers at different scroll speeds
- "Fog" layer moves slowest
- "Spire" layer moves faster for 3D depth illusion

---

## 5. Narrative & World Design

### 5.1 The Setting: "The Drowned Silence"

**History:** 200 years ago, a toxic, sentient mist called "The Corrupt" rose from oceans. It stays at sea level, dissolving anything organic or metallic that lingers in it.

**Current State:** Humanity survives on The Spires—massive skyscrapers connected by suspension bridges and ziplines.

**Geography:** Massive vertical world. Key locations:
- The Gilded Gardens (Act 1—lower levels, abandoned greenhouse)
- The Foundry & The Echoes (Act 2—mid-levels, industrial ruins)
- The Spire Peak (Act 3—top of the world, crumbling exterior)
- Aethelgard (the last city, where the game begins)

### 5.2 Protagonist: Caelum

**Role:** Courier of the Shards (scavenger, not a hero).

**Equipment:** Specialized suit with wings made of Prismatic Aegis (rare glass that repels fog).

**Story Arc:**
- Opening: Retrieving Memory Core from sunken lab when wings are shattered by mysterious shadow
- Ground-bound (fatal condition without wings)
- Ascends the Spires seeking Glass to repair wings
- Discovers the truth about the world's core contradiction

### 5.3 Narrative Structure

**Act 1: The Ascent (The Gilded Gardens)**  
- Gameplay Focus: Learning dash-kill reset
- Character: Meet Elara, old tinkerer in abandoned greenhouse
- Conflict: Learn that the "Shadow" that hit you is another Glass Wing pilot (shouldn't exist)
- Goal: Harvest Glass from Sentinels (haywire automated security drones)

**Act 2: The Mid-Game Twist (The Foundry & The Echoes)**  
- Gameplay Focus: Master Parry and Time-Slow mechanics
- Discovery: Find "Echoes"—audio logs in shards of dead Sentinels
- THE TWIST: Prismatic Glass CREATES the fog. The more glass society makes, the more fog rises.
- Revelation: "Monsters" in the mist are shattered pilots consumed by glass, part of a hive-mind.

**Act 3: The Moral Choice (The Spire Peak)**  
- Gameplay Focus: High-speed aerial combat mastery
- Antagonist: Unit Zero (the original creator of Prismatic Glass)
- Unit Zero's Goal: "Shatter the Spire" and let fog consume everyone so the Hive Mind preserves memories forever
- The True Conflict: Not saving status quo, but giving humanity a chance to survive without Glass

### 5.4 Dual Endings

**Ending A: The Clear Sky (The "Main" Ending)**
- Requirement: Collect all 10 Memory Cores throughout the game
- Outcome: Reverse Fog Generators, mist recedes for first time in centuries
- Final Image: Caelum lands on actual ground, removes glass wings permanently
- Thematic: Humanity can survive and thrive without technological crutches

**Ending B: The Eternal Flight (The "Bittersweet" Ending)**
- Requirement: Finish without all cores
- Outcome: Defeat Unit Zero, but fog remains permanent
- Caelum's Fate: Becomes eternal guardian, airborne forever, protecting Spire from monsters
- Thematic: Sometimes survival requires eternal sacrifice

**Additional Endings:** Multiple variations exist based on player actions/choices.

### 5.5 Narrative Themes

1. **Fragility**: Wings break, city falls apart, one mistake = fog. Glass as metaphor for ego and empty tech.
2. **Verticality as Class**: Rich at top (clean air), poor at bottom (near fog). Ascent = literal social uprising.
3. **Speed vs. Stillness**: Fog rewards speed (staying airborne). City rewards stillness (safety). Caelum bridges both.

### 5.6 UI & Dialogue

**Typewriter Dialogue System:**
- Elara's voice guides the player via text, one character at a time
- Audio logs (Echoes) reveal lore through environmental storytelling
- HUD elements: Health, dash state, collectible tracker (Memory Cores)

---

## 6. Visual Style: "Gothic Neon"

**Canvas Resolution:** 640x360 (internal) scaled 2x via CSS. 16:9 aspect ratio, optimized for 360px screen height with readable 32px character sprites.

**Rendering Optimization:** 
- Small resolution = fast physics calculations, hundreds of glass particles without performance hits
- CSS `image-rendering: pixelated;` for sharp pixel art aesthetic
- Lightning-fast on MacBook even at high particle counts

**Aesthetic:** Dark, hand-drawn silhouettes (like Hollow Knight's City of Tears) contrasted with bright, glowing neon effects.

**Color Palette:**
- Deep blacks/dark purples for background and environment
- Bright neon blues, cyans, magentas for Glass effects and UI
- Muted greens/browns for the corrupted world

**Caelum (Player Character) Design:**
- Abstract dark silhouette with minimal features (to match "Shadow Pilot" lore)
- Wings: Bright, translucent cyan/blue neon glow
- After-Image: Faint neon trail during high-speed movement
- Prototyping: Start with black rectangle + blue line for wings; looks styled immediately

**Visual Assets (Placeholder Approach):**
- **Stage 1**: Colored rectangles graybox (32x32 or 64x64) to perfect gameplay
- **Stage 2**: Add neon silhouette art for Caelum and environment
- **Stage 3**: Glass effects (glowing particle trails, shard bursts, neon outlines)
- **Stage 4**: Background parallax silhouette layers with neon accents

### 6.5 Audio & Sound Design

**Development Strategy:** Code Logic First, Audio Late.

**Sound Trigger Functions:**
- In Player.js and Enemy.js, create empty placeholder functions (e.g., `this.playShatter()`, `this.playCrunch()`)
- These functions can console.log for now; actual audio hooks up later

**Music Direction:**
- **Exploration Mode** (Low-Fi/Ambient): Hollow Knight-style atmospheric background
- **Combat Mode** (Heavy Synth/Distorted): High-energy, fast-paced during enemy chains and dashes

**Essential SFX (Three Sounds = Feeling Real):**
1. **Glass Clink**: High-pitched sound on dash initiation
2. **Heavy Crunch**: Deep impact sound when killing enemy
3. **Wind Whoosh**: Breezy sound on jump/air movement

**Audio Production Timeline:** Implement after movement and combat mechanics are 100% locked in.

---

## 7. Development Roadmap (4 Phases)

### Phase 1: The "Hollow Knight" Movement [v1.0.0]
Focus: Precision platforming and "Juicy" feel.
- [ ] Constant Velocity: Instant horizontal acceleration
- [ ] Variable Jump: Release early = reduced height
- [ ] Coyote Time: 6-frame grace period after ledge walk-off
- [ ] Input Buffer: Jump registered 0.1s before landing

### Phase 2: The "Katana ZERO" Dash [v1.1.0]
Focus: Lethal, fast-paced combat resets.
- [ ] State Machine: IDLE | DASH | RECOIL implementation
- [ ] Dash Vector: 1200 px/s in input direction, no gravity during dash
- [ ] Combat Reset: Hit during dash = RECOIL state + launch upward + dash reset
- [ ] Hit-Stop: 3-frame game freeze on hit connect

### Phase 3: The "Glass" Visuals [v1.2.0]
Focus: Feedback and atmosphere.
- [ ] Screenshake: Camera offset on impact
- [ ] Glass Shards: Particle system with gravity, rotation, opacity decay
- [ ] Ghost Trail: Player shadow every 2 frames during dash, fades out

### Phase 4: Narrative & World [v1.3.0]
Focus: The "Spires" and "The Fog".
- [ ] Tilemap System: 0=Air, 1=Solid, 2=Hazard (Fog)
- [ ] Typewriter Dialogue: Character-by-character text display
- [ ] Background Parallax: 3 layers at different scroll speeds
- [ ] Level progression: Act 1, 2, 3 with cutscenes

---

## 8. Confirmed Specifications Summary

### Gameplay Confirmed
- ✅ **Enemy Respawn**: All enemies respawn at save benches (Hollow Knight-style)
- ✅ **Dash Duration**: Fixed number of frames (a few seconds)
- ✅ **Difficulty Curve**: Single fixed difficulty that progressively scales (like Hollow Knight)
- ✅ **Time-Slow Ability**: Unlockable mechanic acquired early in the game
- ✅ **Parry Mechanic**: Separate system requiring precise timing
- ✅ **Memory Cores**: 10 cores required for main ending; multiple endings exist
- ✅ **Fog Hazard**: Damage over time (grace period, then gradual damage)

### Level Design Confirmed
- ✅ **Camera**: Continuous scrolling with smooth tracking (Hollow Knight-style)
- ✅ **Room Count**: 5-6 rooms per level, variable sizes (some larger, some smaller)
- ✅ **Boss Structure**: Unit Zero is the only main boss fight; minibosses throughout
- ✅ **Save System**: Manual save benches (like Hollow Knight) with health regeneration

### Story & Experience Confirmed
- ✅ **Narrative Focus**: Game is primarily story-driven; dialogue pacing to be experimented
- ✅ **New Game+**: Not planned for initial release
- ✅ **Canvas Resolution**: 640x360 (scaled 2x), 16:9 aspect ratio
- ✅ **Audio Strategy**: Code first, audio late (placeholder sound triggers now, SFX/music later)
- ✅ **Caelum Design**: Dark silhouette with neon cyan wings and after-image trail

### Development Workflow
1. **Stage 1 (Graybox)**: Code with colored rectangles only
2. **Stage 2 (Art)**: Add neon silhouette visuals for Caelum and environment
3. **Stage 3 (Polish)**: Integrate glass particle effects and visual feedback
4. **Stage 4 (Audio)**: Hook up sound effects and music after mechanics are final

---

## 9. Summary

Glass Wing is a **narrative-driven action-platformer with a twist**: the core gameplay (dash-kill-reset verticality) and core story (glass creates the problem) are perfectly aligned. The player's journey climbing the Spires mirrors the thematic exploration of technology, fragility, and survival.

**Core Gameplay Loop:**
1. Dash into enemies in mid-air
2. On hit: Get launched upward, dash resets instantly
3. Chain kills to climb higher up the level
4. Manage time in The Fog (damage over time, not instant death)
5. Reach save benches to checkpoint and regenerate health

**Development Approach:**
- **Phased**: Movement → Combat → Visuals → Narrative (each phase locks in before next starts)
- **Feel-First**: Precision platforming and juicy combat feedback before feature bloat
- **Graybox Early**: Colored rectangles only until mechanics are 100% perfect
- **Audio Late**: Sound triggers coded as placeholders; actual SFX/music added after gameplay is final

**Story Delivery:**
- **Story-First Narrative**: Dialogue and cutscenes woven throughout (pacing TBD via experimentation)
- **Dual Endings**: Main ending requires all 10 Memory Cores; alternate path still provides complete story
- **Progressive Difficulty**: Single difficulty curve that escalates from Act 1 → 2 → 3, similar to Hollow Knight

**Highest Priorities:**
1. Make the dash-kill-reset loop feel incredible (snappy, responsive, rewarding)
2. Ensure the moral twist (glass creates fog) lands naturally through environmental storytelling
3. Balance accessibility (screen-by-screen teaching) with challenge (minibosses test mastery)

**What Makes Glass Wing Unique:**
- The vertical progression mechanic (climbing via air kills) hasn't been done exactly this way
- Gameplay and narrative are intrinsically linked (using glass to escape the fog that glass created)
- Aesthetic fusion of Gothic silhouettes + Neon cyberpunk creates distinct visual identity
- Continuous save system (benches) + challenge per room creates tension without frustration