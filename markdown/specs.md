GLASS WING - Final Technical Specifications

1. Canvas Resolution: 640x360 (Scaled 2x)

The Choice: Internal Resolution of 640x360, scaled up via CSS to fit the browser window.

Why: * This is exactly 1/3rd of 1080p, maintaining a perfect 16:9 aspect ratio.

The "Pixel Art" Advantage: Working with smaller numbers makes math much easier (e.g., a 32px character feels "right" on a 360px high screen).

Performance: Your MacBook won't have to calculate physics for a massive 4K canvas; it stays lightning-fast even with hundreds of glass particles.

Implementation: Set canvas.width = 640 and canvas.height = 360. Use CSS image-rendering: pixelated; to keep everything sharp.

2. Sound Direction: "The Rhythm of the Glass"

The Strategy: Code Logic First, Audio Late.

Implementation Plan: * In your Player and Enemy classes, create "Sound Trigger" functions (e.g., this.playShatter()).

For now, just leave these functions empty or have them console.log("SHATTER").

The Aesthetic: The music should be "Low-Fi/Ambient" while exploring (Hollow Knight style), but switch to "Heavy Synth/Distorted" during high-speed combat chains.

Key SFX: You only need three sounds to make the game feel "real": A high-pitched Glass Clink (Dash), a Heavy Crunch (Kill), and a Wind Whoosh (Jump).

3. Caelum Design: The "Glow-Trim" Silhouette

The Choice: Abstract Silhouette with Neon Highlights.

Visual Detail: * Caelum should be a dark, nearly black silhouette (to match the "Shadow Pilot" lore).

The "Wing" Highlight: His wings should be bright, translucent blue/cyan.

The "Trail": When he moves at high speed, he should leave a faint neon "after-image."

Why: * Ease of Animation: A silhouette is much easier to animate than a detailed human face/armor.

Readability: In a fast-paced game like Katana ZERO, the player needs to see where they are instantly. A glowing blue wing against a dark background is perfectly readable.

Prototyping: You can start with a simple black rectangle with a blue line on the back. It will look "styled" immediately without needing professional art.

4. Summary of Developer Workflow

Stage 1: Code the 640x360 "Graybox" (Rectangles only).

Stage 2: Add the Neon Silhouette art for Caelum.

Stage 3: Hook up the "Shatter" sounds once the movement is 100% perfect.