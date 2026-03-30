# GLASS WING — Full Story Development Plan

---

## Overview

This document is the complete narrative and development roadmap for Glass Wing. It covers every story beat, gameplay event, dialogue trigger, environmental detail, and mechanical unlock from the opening frame to the final ending. It is organised by Act, then by Zone, then by individual events in the order they occur. Where relevant, technical implementation notes are included.

The game is divided into a Tutorial Prologue and three Acts, followed by two possible endings. Every story beat is designed to be delivered through gameplay, environment, dialogue, or Echo logs — never through cutscenes alone.

---

## The World at a Glance

**The Drowned Silence** is what remains of the world. Two hundred years ago a toxic sentient fog called The Corrupt rose from the oceans. It dissolves anything organic or metallic left in it for too long. Nobody knows exactly why it came.

Humanity survives on **The Spires** — the skeletal remains of a great city, now a vertical civilisation built on the upper floors of ancient skyscrapers. The rich live at the top where the air is clean. The poor live at the bottom, closest to the fog. Between them is everything — black markets, abandoned floors, automated Sentinel security drones gone haywire, and the ghosts of the old world.

The material that makes survival possible is **Prismatic Glass** — a rare engineered substance that repels the fog. It is used in suits, in windows, in the bridges between buildings. Without it, everyone dies.

The player character is **Caelum**, a Courier of the Shards. He flies between the Spires on a specialised suit fitted with wings made of Prismatic Glass, retrieving objects and information from the dangerous lower floors for wealthy clients above. He is not a hero. He is a scavenger who is very good at staying alive.

Until the day his wings shatter.

---

## Characters

### Caelum
The player character. Late twenties. Pragmatic, dry, not given to speeches. He cares about survival above ideology — at least at the start. His arc is about being forced to care about something bigger than himself. He speaks rarely but pointedly. He is not a good person but he is trying to be.

### Elara
An old tinkerer living in an abandoned greenhouse on the lowest habitable floor of Aethelgard. She was once an engineer for the city above. She came down voluntarily, which makes her unusual. She knows more than she lets on. She is warm but guarded. She speaks to Caelum like she has been expecting him.

### Unit Zero
The antagonist. The original creator of Prismatic Glass. He has been alive for two hundred years, preserved inside a shattered glass body, riding the hive mind of the consumed pilots. He is not evil. He is a man who made a terrible mistake and has spent two centuries trying to fix it in the worst possible way. His plan — shattering the Spire and letting the fog take everyone — is horrifying but internally logical. He believes the hive mind is a kind of immortality. He believes he is offering salvation.

### The Echoes
Not characters in the traditional sense but voices. Each Echo is a recovered audio fragment from a person who has been consumed by the fog and absorbed into the hive mind. They are memories. Some are from two hundred years ago. Some are from last week. They speak in fragments, loops, unfinished sentences. They are the emotional core of Act 2.

### The Consumed
The monsters in the mist. Former Glass Wing pilots who shattered and were absorbed. They are not enemies in the traditional sense — they are victims. The game never lets the player forget this.

---

## TUTORIAL PROLOGUE — The Crash

### Zone: The Fog Line / Lower Aethelgard

**What the player needs to understand by the end of this section:**
- Who Caelum is and what he does
- What the fog is and why it is dangerous
- That his wings are broken and he is trapped below
- Basic movement, jump, and standard dash
- Who Elara is and what she can offer
- How the Sentinel enemies work
- That Prismatic Glass is the key resource
- The directional dash upgrade
- A sense of how beautiful and dangerous the world is

---

### Event 1 — Opening Cutscene (IMPLEMENTED)

**Trigger:** Game launches, player presses Enter on the main menu.

**What happens:**
The screen is black. Fog rises from the bottom — toxic green-teal tendrils creeping upward. Silhouettes of Spires emerge from the darkness behind it. Caelum falls from the top of the screen, a small dark figure with glass wings catching the faint light. He crashes near the fog line. The wings shatter on impact.

**Narration lines (Caelum internal monologue, timed to the animation):**
1. "200 years ago, the fog came."
2. "It rose from the oceans. Silent. Hungry."
3. "It consumed everything it touched."
4. "Humanity fled upward. Into the Spires."
5. "They built higher. And higher. And higher."
6. "I was one of the few who still went below."
7. "A Courier. A scavenger. A Glass Wing pilot."
8. "Until today."

**Technical note:** Already implemented in `src/states/cutscene.lua`. The narration timing and fog animation are working. The crash landing transitions directly into the game state.

**Design note:** The narration should feel like someone who has told this story before — not dramatic, almost tired. Caelum is not romanticising his situation. He is stating facts.

---

### Event 2 — Waking Up / First Control (IMPLEMENTED)

**Trigger:** Cutscene ends, game state loads.

**What happens:**
Caelum is standing on the lowest habitable floor of Aethelgard — the Gilded Gardens level. The fog is visible below, a thick luminous layer just beneath the floor grating. The environment is dark, overgrown, and beautiful in a ruined way. Immediately Elara's dialogue triggers.

**Design note:** The player has control but dialogue is active so they cannot move yet. This is intentional — it forces the player to read the dialogue before running off.

---

### Event 3 — Elara Introduction Dialogue (IMPLEMENTED)

**Trigger:** Game state enters for the first time.

**Dialogue:**
- Elara: "You made it. Barely, by the look of those wings."
- Elara: "I haven't seen a Glass Wing pilot come down this low in years. Most don't survive it."
- Caelum: "I need them fixed. The Prismatic shards. I know you work with glass."
- Elara: "Work with it, yes. Conjure it out of thin air, no. You'll need to pull it from the Sentinels."
- Elara: "They've gone haywire. But the glass in their cores is still good. Still pure."

**What the player learns:**
- Elara is an ally and a resource
- The Sentinels have Prismatic Glass inside them
- Caelum needs glass to fix his wings
- The Sentinels are dangerous

**Design note:** Elara does not explain everything. She does not say why the Sentinels have gone haywire. She does not say what she used to do. These are threads for later.

---

### Event 4 — The Sentinel Encounter (IMPLEMENTED)

**Trigger:** Player dismisses Elara's dialogue and begins moving right.

**What happens:**
The player explores the Gilded Gardens. The environment is an overgrown floor — cracked tiles, hanging plant growth that has pushed through the ceiling from above, broken windows looking out onto fog and the Spire exterior. After about two screens of exploration the player encounters the Sentinel.

**The Sentinel behaviour (IMPLEMENTED):**
- Patrols a section of the floor
- Detects the player at 250px range and switches to chase
- At 120px range winds up with a flashing red indicator then charges at dash speed
- If the player takes damage they lose health and are pushed back
- The Sentinel can only be killed with a dash through its body

**First encounter design note:** The Sentinel should be positioned so the player has space to observe it before it detects them. The patrol should be visible. The player should have a moment to understand what they are looking at before the fight starts. The wind-up flash is the telegraph — players need to see it and react.

**Environmental storytelling:** Near the Sentinel there should be a broken glass case on the wall — the kind that used to hold emergency equipment. It is empty. A faded sign reads SENTINEL MAINTENANCE UNIT. This tells the player without dialogue that the Sentinels were not always enemies.

---

### Event 5 — Prismatic Shard Drop (IMPLEMENTED)

**Trigger:** Sentinel is killed with a dash.

**What happens:**
The Sentinel shatters. A Prismatic Shard drops from its core and lands on the ground, bobbing gently and glowing with pale blue light. The player walks over it to collect it. The inventory counter updates.

**Design note:** The shard should be visually striking — the most beautiful thing in an otherwise dark and ruined environment. This is intentional. The glass is seductive. It is the thing that keeps everyone alive and the thing that is killing everyone. Its beauty should feel slightly wrong.

---

### Event 6 — Return to Elara (IMPLEMENTED)

**Trigger:** Player has at least one Prismatic Shard and returns to the left side of the map where Elara is located (player.x < 200).

**Elara Upgrade Dialogue:**
- Elara: "You did it. That glass core is still warm."
- Elara: "Prismatic glass from a Sentinel. Dangerous work."
- Caelum: "Can you fix the wings now?"
- Elara: "One shard is not enough to rebuild them. But it is enough to tune what is left."
- Elara: "I can recalibrate the directional control. You will be able to dash in any direction. Even upward."
- Caelum: "Do it."
- Elara: "There. The rest of the shards you will have to find yourself. The Sentinels go deeper than this floor."
- Elara: "Go, Caelum. Climb."

**What happens after dialogue:**
- Directional dash is unlocked
- `tutorialComplete` is set to true
- The Glass Wing title card fades in (IMPLEMENTED)
- Game proper begins

**Design note:** Elara's last line — "Go, Caelum. Climb." — is the thematic statement of the entire game. Verticality is progress. Climbing is survival. This line should land with weight.

---

### Event 7 — Glass Wing Title Card (IMPLEMENTED)

**Trigger:** Elara upgrade dialogue completes.

**What happens:**
The screen fades to black. "GLASS WING" appears in the Oxanium font, centered. Below it, in smaller text: "The Drowned Silence." The card holds for about 3 seconds then fades out. The game resumes.

---

## ACT 1 — The Ascent (The Gilded Gardens)

### Zone Overview

The Gilded Gardens is the lowest habitable zone of Aethelgard. It was once a luxury residential floor — a vast greenhouse space built into the upper floors of the lowest Spire. Now it is overgrown and abandoned. Glass has cracked and let in moisture. Plants have taken over. The fog occasionally drifts up through the grating in thin wisps, just enough to be a reminder.

**Visual tone:** Dark green and navy. Cracked glass everywhere. Plants growing through walls. Faint bioluminescence from the fog below giving everything a blue-green tint at the bottom of the screen. Higher up, faint yellow light from above — warmth and safety, out of reach.

**Music tone:** Slow, atmospheric. Distant mechanical sounds. Wind through broken glass.

**What the player needs by the end of Act 1:**
- Understand the basic combat loop
- Have collected several Prismatic Shards
- Have encountered the first Echo log
- Have discovered that the Shadow Pilot exists
- Have unlocked at least one more wing upgrade from Elara
- Have reached the entrance to The Foundry

---

### Zone Structure

The Gilded Gardens is made up of four interconnected rooms:

**Room 1 — The Entry Hall (Tutorial room, already implemented as map1)**
The starting room. Elara's greenhouse is here. One Sentinel. The fog is visible below through floor grating.

**Room 2 — The Overgrown Atrium**
A larger room. Two Sentinels patrolling. The first Echo log fragment is here, embedded in the glass core of one of the Sentinels. Higher platforms requiring the directional dash to reach. A locked door that requires two Prismatic Shards to open.

**Room 3 — The Upper Gardens**
Access requires the directional dash (upward). Three Sentinels. More complex platform layout. Second Echo log. A Memory Core (collectible) hidden on a high ledge. First glimpse of the Shadow through a cracked window — a figure in a glass suit, moving fast, gone before the player can react.

**Room 4 — The Garden Threshold**
The transition room between the Gilded Gardens and The Foundry. One Sentinel, tougher variant. A short cutscene trigger at the door — Caelum looks up at the Spire above, the camera pulls out briefly to show how high he needs to climb. Then the door opens and Act 2 begins.

---

### Story Events in Act 1

#### Event 1.1 — First Echo Log

**Trigger:** Player kills the Sentinel in Room 2 that carries the Echo log. A different visual effect plays when this Sentinel dies — instead of just shattering, its core pulses with blue light before dropping.

**What happens:** A glowing shard drops, slightly different colour to a normal Prismatic Shard — pale gold instead of pale blue. When the player picks it up a text prompt appears: "ECHO FRAGMENT DETECTED. Press E to play."

**When played:**
The screen dims slightly. The Echo log plays through the dialogue engine using the Share Tech Mono font and the ECHO 01 speaker tag. The audio log is a recovered memory.

**Echo 01 — "The First Test"**
- ECHO 01: "...recording. The glass works. God, it actually works. The fog cannot touch it."
- ECHO 01: "We are going to save everyone. We are going to build so high the fog can never reach us."
- ECHO 01: "...I just need to make more of it."

**Design note:** The first Echo log is deliberately optimistic. It sounds like a breakthrough. The player does not yet know this person caused the fog. This makes the later revelation hurt more.

**Technical implementation:** Echo logs are a special type of collectible — an EchoShard object rather than a regular Shard. When collected they are added to an echo log library accessible from the inventory screen. The player can replay them at any time.

---

#### Event 1.2 — Elara Second Conversation

**Trigger:** Player returns to Elara after collecting the first Echo log with at least 3 Prismatic Shards total.

**Dialogue:**
- Caelum: "I found something. An audio log. Inside one of the Sentinels."
- Elara: "..."
- Elara: "What did it say?"
- Caelum: "Someone celebrating. Said the glass worked."
- Elara: "Those logs are old, Caelum. Older than this city."
- Caelum: "How old?"
- Elara: "Old enough that asking questions about them will only make this harder."
- Caelum: "What does that mean?"
- Elara: "It means I will trade you an upgrade for three shards and we will not talk about the logs."

**What the player learns:**
- Elara knows something about the Echo logs
- She is deliberately not telling Caelum
- Something about the logs makes her uncomfortable

**Upgrade unlocked:** Double jump (requires 3 shards). This is presented as Elara adding a secondary thrust mechanism to the remaining wing fragments.

**Design note:** Elara's evasiveness here is the first crack in her warmth. She is not hostile but she is hiding something. The player should feel this.

---

#### Event 1.3 — The Shadow Sighting

**Trigger:** Player reaches Room 3 for the first time.

**What happens:**
As the player enters Room 3, a scripted event plays. The player loses control for two seconds. Through a large cracked window on the right side of the room, a figure in a glass suit moves past at extreme speed — faster than anything the player has seen. The figure is gone in under a second. Caelum stares at the window.

**Dialogue (no character portrait, just text on screen):**
- Caelum: "...what was that."

**Design note:** No explanation. No follow-up. Just a glimpse and a reaction. The player should feel unsettled. This is the first indication that Caelum is not alone below.

---

#### Event 1.4 — Second Echo Log

**Trigger:** Specific Sentinel in Room 3 is killed.

**Echo 02 — "The Rising"**
- ECHO 02: "Day 847. The fog line rose again last night. Third time this month."
- ECHO 02: "The council says it is natural variation. They are lying."
- ECHO 02: "I ran the numbers. The fog rises in direct correlation with glass production output."
- ECHO 02: "Every new window. Every new suit. Every new bridge. The fog gets higher."
- ECHO 02: "I have sent my findings to the council. I do not expect a response."

**Design note:** This Echo is from a different person — a scientist, not the engineer from Echo 01. The player is now getting multiple perspectives on the same truth. The connection between the glass and the fog is being seeded, not stated.

---

#### Event 1.5 — Memory Core 1

**Location:** High ledge in Room 3, requires double jump to reach.

**What it looks like:** A crystalline sphere about 32px across, slowly rotating, emitting soft white light. Distinctly different from Prismatic Shards — more precious looking.

**When collected:** A chime plays. The inventory updates with a Memory Core icon. A brief text appears: "MEMORY CORE 1 OF 10 — RECOVERED."

**Design note:** No explanation of what Memory Cores are yet. The player should feel like they have found something important without knowing why. Elara will explain if the player returns with one.

---

#### Event 1.6 — Elara on Memory Cores

**Trigger:** Player returns to Elara with at least one Memory Core.

**Dialogue:**
- Caelum: "Found something different up there. Not a shard."
- Elara: "Let me see."
- Elara: "...where did you find this?"
- Caelum: "High ledge. Room above the atrium."
- Elara: "These are not Sentinel cores. These are something older."
- Elara: "Memory Cores. The city used them as data storage before the fog came. People uploaded experiences into them."
- Caelum: "Experiences."
- Elara: "Memories. Feelings. Whole moments of someone's life, preserved in glass."
- Elara: "There are ten of them somewhere in the Spire. I have been looking for years."
- Caelum: "What happens if you find all ten?"
- Elara: "..."
- Elara: "Something that might save everyone. Or might not. Keep climbing."

**Design note:** This is the first time Elara expresses anything approaching hope. It should feel fragile. The player now has a reason to collect Memory Cores beyond completionism — there is a promise attached to them.

---

#### Event 1.7 — The Garden Threshold Cutscene

**Trigger:** Player reaches the door to The Foundry in Room 4 after defeating the tougher Sentinel guarding it.

**What happens:**
The door is a massive industrial blast door, partially open. Through the gap, orange-red light spills out — the heat of The Foundry above. The player character stops at the threshold. The camera pulls back to show the exterior of the Spire for the first time — the sheer scale of the climb ahead, the fog far below, the city above still impossibly high.

**Dialogue:**
- Caelum: "One floor down. Forty to go."
- Caelum: "..."
- Caelum: "Fine."

**Design note:** The understatement is intentional. Caelum is not dramatic. He just keeps moving. This small moment should make the player like him.

---

## ACT 2 — The Mid-Game Twist (The Foundry and The Echoes)

### Zone Overview

The Foundry is the industrial heart of the old Spire — the floors where Prismatic Glass was manufactured. It is still active in a broken way. Automated systems still run. Molten glass still flows through pipes. The heat is oppressive. The Sentinels here are more aggressive, faster, and come in larger numbers.

**Visual tone:** Deep orange and red. Industrial machinery. Glass pipes everywhere. Molten glass visible through grates. Steam. The fog is far below but the heat haze makes it feel present.

**Music tone:** Heavier, more mechanical. Industrial percussion. The atmospheric beauty of the Gilded Gardens is gone — this place is hostile.

**What the player needs by the end of Act 2:**
- Understand the full truth: the glass causes the fog
- Understand what the Consumed are
- Know who Unit Zero is
- Have collected at least 5-6 Echo logs
- Have collected Memory Cores 2 through 6
- Have unlocked all remaining wing upgrades
- Have reached the base of the Spire Peak

---

### Zone Structure

The Foundry is larger and more vertical than the Gilded Gardens, with five rooms:

**Room F1 — The Smelting Floor**
Entry room from the Gilded Gardens. Large open space with elevated platforms and a central molten glass channel that acts as an environmental hazard. Three Sentinels, faster variant.

**Room F2 — The Pipe Works**
A complex room of glass pipes and pressure valves. Navigation requires precise directional dashing. Some pipes can be broken to create shortcuts. Echo logs are more numerous here.

**Room F3 — The Core Chamber**
The room where Prismatic Glass was originally synthesised. A massive machine in the centre, still running on some automated cycle. The most dangerous room in Act 2. Five Sentinels including one elite variant. Memory Core hidden behind the main machine.

**Room F4 — The Archive**
A quieter room — a record room where the original engineers kept their logs. Most of the Echo logs in Act 2 are concentrated here. Less combat, more exploration. The player pieces together the full truth of the fog in this room.

**Room F5 — The Ascent Shaft**
A vertical room — a long climb upward using all movement abilities. Consumed enemies appear for the first time here. The room ends at the base of the Spire Peak.

---

### Story Events in Act 2

#### Event 2.1 — First Consumed Enemy

**Trigger:** Player enters Room F5 for the first time.

**What happens:**
A new enemy type appears — visually distinct from the Sentinels. A Consumed is a former pilot, their glass suit fused with their body, their movement erratic and fast. They do not patrol — they swarm. They emerge from the fog vapour rising through floor grates.

**Caelum reaction (internal monologue on first encounter):**
- Caelum: "That is not a drone."
- Caelum: "That was a person."

**Design note:** The Consumed should feel different to fight. They are faster than Sentinels and their attack patterns are less predictable — they do not wind up, they just lunge. The dash-kill still works on them but requires more skill. Every time a Consumed dies it should feel slightly wrong.

---

#### Event 2.2 — Echo Logs in The Archive (Rooms F4)

The Archive contains Echo logs 03 through 07. They tell the story of the fog's origin in fragments, from multiple perspectives. They should be found in rough chronological order of the events they describe but do not need to be collected in order.

**Echo 03 — "The Proposal"**
- ECHO 03: "The council approved the expansion. Forty new floors. They want it done in two years."
- ECHO 03: "That means tripling glass output. The engineer says it is possible."
- ECHO 03: "I asked about the correlation data. They said it was inconclusive."
- ECHO 03: "It is not inconclusive."

**Echo 04 — "The Engineer's Defence" (same voice as Echo 01)**
- ECHO 04: "I know what they are saying. I have seen the reports."
- ECHO 04: "The correlation is real. I will not pretend otherwise."
- ECHO 04: "But the alternative is the fog takes us anyway. At least this way we are high enough that it cannot reach us."
- ECHO 04: "The glass saves more than it costs. It has to."
- ECHO 04: "It has to."

**Echo 05 — "The Night It Rose"**
- ECHO 05: "It came up faster than anyone predicted. Three floors in one night."
- ECHO 05: "We lost seventeen people. Maintenance workers on the lower levels."
- ECHO 05: "The council ordered a media blackout."
- ECHO 05: "The engineer has not left his lab in four days."

**Echo 06 — "Confession" (the engineer again)**
- ECHO 06: "I built this. I built all of it."
- ECHO 06: "The fog. The suits. The city. All of it comes back to me."
- ECHO 06: "I thought I was saving them."
- ECHO 06: "..."
- ECHO 06: "I am going below. If there is a way to undo this it will be down there."
- ECHO 06: "If I do not come back, at least someone will know."

**Echo 07 — "From Below" (fragmented, distorted)**
- ECHO 07: "Still here. Changed."
- ECHO 07: "The fog does not destroy. It preserves. It connects."
- ECHO 07: "I can hear them all. Everyone it has ever taken."
- ECHO 07: "I understand now. There is another way."
- ECHO 07: "The Spire must fall."

**Design note:** Echo 07 is the first time the player hears Unit Zero's voice — though they do not know his name yet. The jump from Echo 06 (a man going below in guilt) to Echo 07 (a changed, distorted voice talking about the Spire falling) should be deeply unsettling. The player should understand what happened to the engineer before Caelum does.

---

#### Event 2.3 — Elara's Confession

**Trigger:** Player returns to Elara after collecting Echo 06.

**Dialogue:**
- Caelum: "I found a log. An engineer. He said he built the glass. He said he caused the fog."
- Elara: "..."
- Caelum: "You knew."
- Elara: "Yes."
- Caelum: "How long?"
- Elara: "Since before you were born."
- Elara: "I came down here because I thought if I understood the glass I could find a way to undo it."
- Elara: "I have been here for thirty years. I am not sure it can be undone."
- Caelum: "Why didn't you tell me?"
- Elara: "Because people who know tend to stop climbing."
- Elara: "And I needed you to keep climbing."

**Design note:** This is the scene where the player's trust in Elara is tested. She is not a villain — she withheld the truth for what she believes is the right reason. But the right reason and the right action are not always the same thing. Caelum's response should be flat, not angry — he processes things quietly.

---

#### Event 2.4 — The Shadow Pilot Revealed (First Contact)

**Trigger:** Player reaches Room F5, the Ascent Shaft, for the first time.

**What happens:**
Halfway up the climb, the Shadow Pilot appears. Not as a glimpse this time — as a presence. The player reaches a platform and finds a message scratched into the wall:

*"Turn back, Courier. What is above is worse than what is below."*

The handwriting is jagged, like it was written fast or by someone whose hands no longer work quite right.

**Caelum reaction:**
- Caelum: "Glass Wing pilots carve messages in walls now."
- Caelum: "Noted."

**Design note:** Caelum does not turn back. Of course he does not. But the player should feel the weight of the warning. This is the first direct communication from Unit Zero — though again, the player does not know his name yet.

---

#### Event 2.5 — Memory Cores 2 through 6

These are distributed across the Foundry rooms. Each one requires a specific movement ability to reach:

- **Core 2** — Room F1, requires directional dash upward to reach high platform
- **Core 3** — Room F2, requires breaking a specific pipe to reveal a hidden chamber
- **Core 4** — Room F3, behind the main synthesis machine (high difficulty combat required)
- **Core 5** — Room F4, hidden behind a false wall in the Archive
- **Core 6** — Room F5, near the top of the Ascent Shaft

**Design note:** By the time the player leaves Act 2 they should have 6 of the 10 cores. The remaining 4 are in Act 3. The player who is paying attention will understand why collecting them matters — Elara hinted at it. The casual player will collect them because they are there.

---

## ACT 3 — The Moral Choice (The Spire Peak)

### Zone Overview

The Spire Peak is the top of Aethelgard — the highest floors, where the wealthy live in clean air and glass palaces. But something is wrong. The floors are empty. The people who lived here are gone. Glass is cracked everywhere. The Sentinels have been smashed, not by the player but by something else. Fog tendrils creep through broken windows at impossible heights.

**Visual tone:** Cold white and pale blue. Opulent but abandoned. Cracked chandeliers. Expensive furniture coated in glass dust. The fog is visible outside every window, higher than it should ever be. The sky above is almost visible — pale grey, almost white. The first hint of actual sky the player has seen.

**Music tone:** Sparse, haunting. The industrial weight of the Foundry is gone. This is something more fragile and more final.

**What the player needs by the end of Act 3:**
- Understand Unit Zero fully — his history, his motivation, his plan
- Make the final moral choice through action
- Collect Memory Cores 7 through 10 (if going for Ending A)
- Defeat Unit Zero in the final encounter
- See the ending

---

### Zone Structure

The Spire Peak has three rooms and a final encounter arena:

**Room P1 — The Empty Palace**
The first floor of the Peak. A grand hall, completely abandoned. Signs of hasty evacuation everywhere — overturned furniture, personal items left behind. No enemies. Just atmosphere and one Echo log.

**Room P2 — The Glass Garden**
A rooftop garden made entirely of Prismatic Glass — sculptures, trees, everything. It should be the most beautiful room in the game. And it is cracking. Fog is coming through the floor in thin lines. Three Memory Cores are here, scattered among the sculptures. The Shadow Pilot is visible in the distance for the third time — standing still, watching.

**Room P3 — The Threshold**
A short corridor leading to the final arena. Unit Zero is here, standing in the doorway, not attacking. He speaks.

**The Final Arena — The Exterior**
The crumbling exterior of the tallest building in the world. Open sky. The fog below and above. The final battle.

---

### Story Events in Act 3

#### Event 3.1 — Echo 08 in the Empty Palace

**Echo 08 — "The Evacuation"**
- ECHO 08: "The council ordered a full evacuation of the Peak three days ago."
- ECHO 08: "Nobody knows where they went. The transports left but nobody saw them arrive anywhere."
- ECHO 08: "The fog is at floor 80. It was at floor 60 last month."
- ECHO 08: "Something is accelerating it."

---

#### Event 3.2 — Memory Cores 7, 8 and 9

All three are in Room P2, the Glass Garden. They require the full movement toolkit to reach — precise directional dashing, double jumping, careful navigation of the cracking glass platforms.

**Design note:** The Glass Garden should be the most demanding platforming room in the game. The beauty of the environment and the difficulty of the traversal should feel connected — you are fighting for something worth fighting for.

---

#### Event 3.3 — Unit Zero Speaks (Room P3)

**Trigger:** Player enters Room P3.

**What happens:**
Unit Zero is standing in the doorway. He does not attack. His suit is shattered and fused — glass and body indistinguishable. He is terrifying but he is not raging. He is calm.

**Dialogue:**
- Unit Zero: "Courier."
- Caelum: "You are the one who hit me."
- Unit Zero: "I was trying to stop you reaching this floor. Not to harm you."
- Caelum: "You shattered my wings."
- Unit Zero: "Yes. I am sorry for that. Genuinely."
- Caelum: "What happened to the people who lived here?"
- Unit Zero: "They are below. They are part of it now. They are not suffering."
- Caelum: "You took them."
- Unit Zero: "I gave them to something larger than themselves. Something that does not forget."
- Unit Zero: "That is what I am offering everyone. All of them. Forever."
- Caelum: "That is not your decision to make."
- Unit Zero: "It was not my decision to build the glass either. But I did. And here we are."
- Unit Zero: "Come outside, Courier. Let us finish this."

**Design note:** Unit Zero should not sound like a villain. He should sound like a man who has been in pain for two hundred years and has arrived at a terrible peace. The player should understand him even while opposing him. This conversation is the moral and thematic heart of the game.

---

#### Event 3.4 — The Final Battle

**Location:** The exterior of the Spire. An arena of crumbling ledges, glass platforms, and open air. The fog is far below. The sky is above. Wind.

**Unit Zero's combat design:**
This is a multi-phase boss fight. Unit Zero is a Glass Wing pilot — he fights the same way Caelum does. He dashes. He chains kills. He is what Caelum could become if he chose wrong.

**Phase 1 — The Mirror:**
Unit Zero matches the player's movement speed. He dashes horizontally. He can only be damaged by a dash-kill during his recovery frames after a dash. Health bar: 6 hits.

**Phase 2 — The Consumed:**
At half health Unit Zero calls fragments of the hive mind — small Consumed enemies that swarm the arena. The player must dash-kill the Consumed to reset their dash and then use that reset to hit Unit Zero. This phase tests the chain-kill mechanic at its most demanding.

**Phase 3 — The Shattering:**
At low health Unit Zero begins to crack. Glass fragments trail behind him. He moves faster. His dashes become directional — he can dash upward and diagonally, mirroring the player's full toolkit. The arena begins to crumble. Platforms fall. The fight becomes vertical.

**Defeat:**
Unit Zero is hit for the final time. He shatters — not violently, but slowly, pieces drifting upward and outward. The hive mind fragments. The Consumed in the arena stop moving. A silence.

**Post-battle dialogue:**
- Unit Zero (fragmenting): "You know the glass still rises the fog."
- Caelum: "I know."
- Unit Zero: "Then what have you saved them from."
- Caelum: "The choice was yours to make. Not yours."
- Unit Zero: "..."
- Unit Zero: "Find another way then, Courier."
- Unit Zero: "Find another way."

**Design note:** Unit Zero's last words are not defeated words. They are a charge. He is passing the responsibility to Caelum. The ending depends on whether Caelum has done enough to answer that charge.

---

## THE ENDINGS

### Ending A — The Clear Sky (Good Ending)

**Requirement:** All 10 Memory Cores collected before defeating Unit Zero.

**What happens:**
After Unit Zero is defeated, Caelum stands on the exterior of the Spire. He opens the inventory. The 10 Memory Cores glow. He looks at Elara's greenhouse far below — a tiny green light in the darkness.

A cutscene plays. Caelum takes the Memory Cores to the old glass synthesis machine in the Foundry. Elara is there — she has climbed up to meet him. She interfaces the cores with the machine. The machine reverses. Instead of producing glass that feeds the fog, it begins to break it down.

The fog recedes. Slowly at first, then faster. The screen fills with the image of the fog dropping floor by floor, revealing the ground below — actual ground, earth and stone and old streets, seen for the first time in two hundred years.

Final shot: Caelum is standing on the ground. He removes his glass wings — the broken things he has been fighting to repair this whole game — and sets them down. He does not need them to fly anymore. He can just stand.

**Final narration:**
- Caelum: "Elara asked me what I would do now."
- Caelum: "I said I did not know."
- Caelum: "For the first time in my life, that felt like an answer."

---

### Ending B — The Eternal Flight (Bittersweet Ending)

**Requirement:** Fewer than 10 Memory Cores collected when Unit Zero is defeated.

**What happens:**
After Unit Zero is defeated, Caelum stands on the exterior. The fog remains. It always remains. He looks down at it for a long time.

A cutscene plays. Caelum returns to Elara. She looks at his wings — repaired now, stronger than before. She does not say anything about the fog. She knows.

Final shot: Caelum launches from the top of the Spire. He is flying again — properly flying, wings catching the light. But the fog is still there below. It always will be. He will spend his life above it, protecting the people in the Spires from what comes up from below. He has become something between a guardian and a ghost.

**Final narration:**
- Caelum: "I never found another way."
- Caelum: "But I kept looking."
- Caelum: "Some days that is enough."

---

## TECHNICAL IMPLEMENTATION NOTES

### Room Transition System
Each room needs a trigger zone at its exit point. When the player enters the trigger zone the current room unloads and the new room loads, with the player spawning at the corresponding entry point. The camera should fade to black between rooms.

### Echo Log Library
Echo logs collected by the player are stored in a persistent table. They are accessible from the inventory screen under a dedicated ECHO LOGS tab. Each log has a title, a speaker tag, and the full dialogue. Played logs are marked as played but can be replayed.

### Memory Core Tracker
A persistent integer 0-10. Checked at the point of Unit Zero's defeat to determine which ending plays. Should be visible in the inventory screen.

### Elara Dialogue Tree
Elara's dialogue should be implemented as a state machine. Different conversations unlock based on: shards collected, echo logs found, memory cores found, current act. She should have idle dialogue too — small lines she says when the player walks near her that add texture to her character without being story-critical.

### Unit Zero Boss State Machine
Unit Zero's three combat phases should each be a separate state. Phase transitions trigger at 4 health (Phase 2) and 2 health (Phase 3). The Consumed spawning in Phase 2 uses the existing enemy spawning system with a new Consumed enemy type.

### The Fog Hazard
Below a certain Y threshold in every room the fog is present as an instant-kill zone. Caelum's suit protects him briefly — a 2-second warning glow before the fog kills him — giving the player a chance to jump out. Falling into the fog in the final arena during the boss fight is immediately fatal.

---

## PACING NOTES

The game should take approximately 4-6 hours on a first playthrough. The distribution of content across acts is roughly:

- Tutorial Prologue: 20-30 minutes
- Act 1 (Gilded Gardens): 60-90 minutes
- Act 2 (The Foundry): 90-120 minutes
- Act 3 (Spire Peak + Final Battle): 60-90 minutes

The Echo logs should be paced so the player never finds two major revelatory logs in the same room back to back. Give them space to process. The Memory Cores should be distributed so a player who explores thoroughly will find 8-9 naturally, requiring only one or two deliberate searches to reach 10.

The tonal shift between acts is intentional and should be reinforced by the music, visual palette, and enemy behaviour. The Gilded Gardens should feel survivable. The Foundry should feel dangerous. The Spire Peak should feel final.

---

*End of Plan — Glass Wing v1.0 Narrative Document*
*Last updated: Development Session 3*