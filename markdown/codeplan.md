GLASS WING - Technical Master Plan (Vanilla JS)

1. Project Philosophy

Engine-less: No external heavy engines (Unity/Phaser). Pure JavaScript + HTML5 Canvas.

Workflow: VS Code + Terminal + Chrome/Safari for live-reloading.

Architecture: Class-based OOP (Object-Oriented Programming). Every game object (Player, Enemy, Particle) is its own self-contained Class.

2. macOS Environment Setup

Node.js: Ensure Node is installed on your Mac.

Initialize with Vite:

# Run in VS Code Terminal
npm create vite@latest glass-wing -- --template vanilla
cd glass-wing
npm install
npm run dev


Vite Benefit: Every time you save a file in VS Code, the browser window on your Mac will instantly refresh.

3. Core File Structure

Organize your src/ folder like this to keep your code clean:

/src
├── main.js          # Game Loop, Canvas Init, Global State
├── Input.js         # Keyboard Listeners & Input Buffering
├── Camera.js        # Smooth Following & Screenshake
├── Player.js        # Physics, Dashing, State Machine
├── Enemy.js         # AI, Hitboxes, Respawn Logic
├── Particles.js     # Glass Shards & Visual Effects
├── Level.js         # Tilemap Data & Collision Grid
└── UI.js            # Dialogue Boxes & HUD


4. Development Sprints (The Roadmap)

Phase 1: The "Hollow Knight" Movement [v1.0.0]

Focus: Precision platforming and "Juicy" feel.

[ ] Constant Velocity: Implement this.vx and this.vy. Ensure horizontal movement is instant (no acceleration) for maximum control.

[ ] Variable Jump: If the player releases the Jump key while moving up, multiply vy by 0.5.

[ ] Coyote Time: Give the player a 6-frame "grace period" to jump after walking off a ledge.

[ ] Input Buffer: If the player presses Jump 0.1s before landing, trigger the jump automatically upon landing.

Phase 2: The "Katana ZERO" Dash [v1.1.0]

Focus: Lethal, fast-paced combat resets.

[ ] State Machine: Implement this.state = 'IDLE' | 'DASH' | 'RECOIL'.

[ ] Dash Vector: On Dash (X key), freeze gravity and set velocity to 1200 in the direction of held Arrow Keys.

[ ] Combat Reset: Create a checkHit() function. If the player overlaps an Enemy during a Dash:

Set player.state = 'RECOIL'.

Apply vy = -12 (The "Pop" launch).

Reset canDash = true.

[ ] Hit-Stop: Implement a 3-frame "Freeze" on the entire game loop when a hit connects.

Phase 3: The "Glass" Visuals [v1.2.0]

Focus: Feedback and Atmosphere.

[ ] Screenshake: In Camera.js, add a shake(intensity) function that offsets the Canvas ctx.translate().

[ ] Glass Shards: Create a Particle system where each shard has its own gravity, rotation, and opacity decay.

[ ] Ghost Trail: Every 2 frames during a Dash, spawn a "Shadow" of the player's current position that fades out.

Phase 4: Narrative & World [v1.3.0]

Focus: The "Spires" and "The Fog".

[ ] Tilemap System: Define levels using 2D arrays.

0: Air | 1: Solid | 2: Hazard (The Fog).

[ ] Typewriter Dialogue: Create a UI.js class that displays text one character at a time for Elara’s instructions.

[ ] Background Parallax: Draw 3 layers of backgrounds. The "Fog" layer moves slower than the "Spire" layer to create 3D depth.

5. Critical Mathematical Formulas

Keep these in your head (or your code) for the "Feel":

AABB Collision (The "Is Touching" check):

if (rect1.x < rect2.x + rect2.w &&
    rect1.x + rect1.w > rect2.x &&
    rect1.y < rect2.y + rect2.h &&
    rect1.h + rect1.y > rect2.y) {
    // HIT!
}


Delta Time (Mac Optimization):
Ensure all movement is multiplied by dt so the game runs the same on a 60Hz or 120Hz MacBook screen.
this.x += this.vx * dt;

Screen Shake Decay:
this.shakeIntensity *= 0.9; (This makes the shake start violent and fade out smoothly).

6. Pro Tips for VS Code Development

Debugging: Use console.log(this.state) if your character gets stuck in a dash.

Assets: Keep your sprites small (32x32 or 64x64). Since this is a "Pure Code" project, you can even use colored rectangles first to get the gameplay 100% right before adding art.

Git: Run git init in your folder. Commit your code every time you finish a Phase (e.g., "Finished Dash Reset").