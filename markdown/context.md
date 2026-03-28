PROJECT CONTEXT: GLASS WING

1. Core Identity

Title: Glass Wing

Genre: High-speed Precision Action-Platformer.

Primary Inspirations: * Katana ZERO: For the one-hit lethality, room-clearing speed, and "Time-Slow" mechanics.

Hollow Knight: For the precise "pogo" movement (down-striking to bounce), atmospheric world-building, and tight platforming.

Celeste: For the dash-reset mechanics and screen-by-screen challenge.

2. The "Game Feel" (The Secret Sauce)

Verticality: Unlike most platformers, the player "climbs" the level by chain-killing enemies in the air.

The Pop Recoil: On a successful dash-kill, the player is launched upward (vy = -12) and their dash is instantly reset.

Fragility: The player’s wings are made of glass. Staying on the ground is dangerous due to "The Corrupt" fog.

Zero Latency: Movement must be "snappy"—reaching max speed in 1 frame (no sliding/ice-physics).

Juice: Heavy use of "Hit-Stop" (freezing the game for 3-5 frames on impact) and "Screenshake" for visceral feedback.

3. Narrative & World

The Setting: A world drowned in a sentient toxic fog ("The Corrupt") that stays at sea level. Humanity survives on the tops of massive skyscrapers ("The Spires").

The Protagonist: Caelum, a scavenger whose "Glass Wings" are shattered.

The Hook: The very glass used to survive (and used by the player to fight) is actually what is creating the fog. The player must climb from the foggy bottom to the sun-drenched peak.

Visual Style: "Gothic Neon." Dark, hand-drawn silhouettes for the background (like City of Tears) contrasted with bright, glowing neon "Glass" effects for the player and enemies.

4. Technical Stack

Environment: MacBook + VS Code + Vite.

Language: Vanilla JavaScript (ES6 Classes).

Engine: "Pure Code" / Custom Engine using HTML5 Canvas API (No Phaser/Unity).

Architecture: * requestAnimationFrame game loop.

AABB (Axis-Aligned Bounding Box) for collisions.

State-Machine based player logic.

Delta Time (dt) scaling for 120Hz/60Hz Mac compatibility.

5. Current Development State

Concept: Finalized.

Movement Prototype: "Feel" verified via web-prototype (snappy jump, directional dash, recoil-on-hit).

Next Steps: Setting up the Vite project structure in VS Code and implementing the Player.js class with "Coyote Time" and "Input Buffering."

6. Keywords for Future Prompts

"AABB Collisions", "State Machine", "Input Buffer", "Coyote Time", "Vanilla JS Canvas", "Hit-stop logic", "Parallax scrolling", "Delta Time scaling".