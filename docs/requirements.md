# Squareheads — Functional Requirements

> **Methodology:** SDD — Specs Driven Design  
> **Status:** Base document generated via reverse engineering (2026-05-11)  
> **Engine:** GameMaker Studio 2 (GML)  
> **Evidence source:** All GML scripts and object definitions in `/objects/` and `/scripts/`

---

## Project Overview

Squareheads is a 2D platformer-puzzle game built in GameMaker Studio 2. The player controls a square-shaped hero who must escape short, self-contained levels by using a **cloning mechanic**: recording movement sequences that play back in a loop as autonomous clones. The game contains 43 playable levels in the current build: 20 Stage A levels, 20 Stage B levels, and 3 v1.20 continuation levels (`Rm_V120_1`–`Rm_V120_3`), plus a meta-progression layer with ratings, per-level scoring, and collectibles.

The game supports **keyboard + mouse** input and **gamepad** input (tested on standard Xbox-style controllers). An early language selection system is present in the game manager, covering Spanish, English, Chinese, Japanese, Russian, French, German, and Italian — though only `global.esp = true` is activated in the current build.

---

## Core Gameplay Goal

In each level, the player must guide the hero to the **exit door** by creating clones, solving environmental puzzles, and avoiding death conditions. The game tracks time, clone efficiency, and collectible acquisition to issue a per-level **rating** (0–4 points, mapped to medal tiers: None, C, B, A, S).

---

## Functional Requirements

---

### FR-001 — Player Movement

**Description:** The hero must move horizontally, jump, and apply gravity using keyboard or gamepad input.

**Expected Behavior:**
- The hero moves left/right using `A`/`D` or gamepad D-pad / left stick (deadzone: 0.25).
- The hero jumps with `Space` or gamepad face button 1 (A on Xbox).
- Gravity is applied continuously when the hero is not on a solid surface or clone.
- Jump is variable: releasing Space early while ascending causes the vertical speed to be clamped to `jumpSpeed / 2`.
- A dash mechanic is available via `Shift` / **Right Bumper (RB / `gp_shoulderr`)**: while moving horizontally, gravity is nullified for 30 frames (Alarm 3).

**Default Physics Values (from `Obj_hero/Create_0.gml`):**
- `runSpeed = 4`
- `jumpSpeed = -4`
- `gameGrav = 0.09`

**Acceptance Criteria:**
- Given the hero is on a solid surface, when the player presses `Space`, then the hero's ySpeed is set to `jumpSpeed`.
- Given the hero is airborne, when `Space` is released while `ySpeed < jumpSpeed/2`, then `ySpeed` is clamped to `jumpSpeed/2`.
- Given the hero is moving horizontally and `Shift` is held, when the player is not on the ground, then `ySpeed = 0` and gravity is suspended for 30 frames.
- Given the hero is standing on an `Obj_clone`, when the clone moves, then the hero is carried by the clone's xSpeed and ySpeed.

**Related Systems:** Movement System, Collision System, Clone Carry System  
**Related Entities:** Hero (`Obj_hero`), Platforms (`Obj_block`, `Obj_big`, `Obj_block_mid`, `Obj_block_big`, `Obj_block_Lshape`), Clone (`Obj_clone`)

**Evidence Found:**
- `scripts/Script_move_state/Script_move_state.gml`
- `objects/Obj_hero/Create_0.gml`
- `objects/Obj_hero/Step_0.gml`

**Notes / Open Questions:**
- The `doublejump` variable is declared but the dash mechanism appears to implement it as a "hover" (not a true second jump). Needs play-testing to confirm intended behavior.
- `downkey` / stick push down appears to add an extra gravity increment mid-air — may function as a fast-fall.

---

### FR-002 — Clone Recording

**Description:** The player must be able to record the hero's movement sequence and spawn a clone that loops that sequence.

**Expected Behavior:**
- Holding `Left Mouse Button` / **Left Trigger (LT / `gp_shoulderlb`)** starts recording.
- Every frame during recording, the hero's `x`, `y`, and `xSpeed` are stored in a `ds_list`.
- Recording is limited to `timetoclone * 5` frames (5 seconds at current FPS).
- Releasing the record button ends recording and spawns `Obj_clone` at the **last recorded position**.
- The clone receives a copy of the full recorded data list and begins playback from the last frame, moving backward (ping-pong loop).
- When recording starts, any previous recording data is cleared.
- If the hero is dead or outside the room when recording, recording is forcibly stopped and no clone is created.
- If a clone already exists (from a previous recording), it is destroyed before a new one is created. *(Needs validation — see Notes.)*

**Acceptance Criteria:**
- Given the player holds LMB, when the hero moves, then each frame's position is appended to `recorded_data`.
- Given the player releases LMB with recorded data, then a clone spawns at the last recorded position.
- Given the hero dies during recording, then recording stops immediately and no clone is spawned.
- Given recording exceeds 5 seconds, then additional frames are not recorded (limit enforced by `clone_record_limit`).

**Related Systems:** Clone System, Recording System  
**Related Entities:** Hero (`Obj_hero`), Clone (`Obj_clone`)

**Evidence Found:**
- `scripts/Script_cloning/Script_cloning.gml`
- `objects/Obj_hero/Create_0.gml` (declares `clone_record_limit`, `recorded_data`)

**Notes / Open Questions:**
- **CONFIRMED (T-011):** No spawn guard exists. The player can create more clones than `max_clones_AX` allows — there is no code that prevents it. `global.current_clones` is tracked purely for the rating criterion: if `current_clones == max_clones_AX` on level exit, the player earns +1 rating point.
- `max_clones_AX` is a design target, not a hard cap. If a spawn limit is desired as a gameplay restriction, it must be implemented explicitly (see T-025).

---

### FR-003 — Clone Playback (Loop)

**Description:** Once spawned, the clone must replay its recorded movement in a continuous ping-pong loop.

**Expected Behavior:**
- The clone moves forward through the recorded data list frame by frame.
- When it reaches the last recorded frame, it reverses direction (plays backward).
- When it reaches the first recorded frame, it reverses again (plays forward).
- The clone's `x` and `y` are set directly to recorded values each frame — it does not simulate physics independently.
- `xSpeed` and `ySpeed` are computed from positional delta each frame for carrying and collision purposes.

**Acceptance Criteria:**
- Given a clone is in playback, when it reaches the end of its recorded data, then `playback_direction` becomes `-1`.
- Given a clone is playing in reverse, when it reaches index 0, then `playback_direction` becomes `+1`.
- Given the clone is playing, then `x` and `y` are assigned directly from the recorded list — not calculated from physics.

**Related Systems:** Clone System, Playback System  
**Related Entities:** Clone (`Obj_clone`)

**Evidence Found:**
- `objects/Obj_clone/Step_0.gml`

**Notes / Open Questions:**
- The ping-pong behavior means clones do not loop cleanly from end to start — they reverse. This may create unwanted spatial oscillation depending on level design. This is the current observed behavior, not necessarily the intended one.

---

### FR-004 — Clone as Platform

**Description:** The hero must be able to stand on top of a moving clone and be carried by it.

**Expected Behavior:**
- If the hero is directly above a clone (`place_meeting(x, y+1, Obj_clone)`), the hero is carried: `x += clone.xSpeed`, `y += clone.ySpeed`.
- Gravity is cancelled while the hero is resting on a clone and `ySpeed >= 0`.
- Horizontal collision with a clone that is not the carrying clone is resolved via standard push-out.

**Acceptance Criteria:**
- Given the hero stands on a clone, when the clone moves horizontally, then the hero's x position follows the clone's xSpeed.
- Given the hero is on a clone and the clone moves downward, then the hero falls with the clone.
- Given the hero falls onto a clone from above, when `ySpeed >= 0`, then ySpeed is set to 0.

**Related Systems:** Collision System, Clone Carry System  
**Related Entities:** Hero (`Obj_hero`), Clone (`Obj_clone`)

**Evidence Found:**
- `scripts/Script_move_state/Script_move_state.gml` (platform carry block)

---

### FR-005 — Clone Magnetic Attach (Climb)

**Description:** The hero must be able to snap onto a clone and ride it directly, losing independent control.

**Expected Behavior:**
- Pressing `E` / **Left Bumper (LB / `gp_shoulderl`)** while overlapping a clone causes the hero to teleport to the clone's exact position.
- While attached, `global.controlersEnabled = false` — the hero cannot move independently.
- Once the attach animation completes (24+ frames of `Spr_C1_hero`), control is restored.
- A snap sound plays on attach.

**Acceptance Criteria:**
- Given the hero is overlapping a clone, when `E` is pressed, then `hero.x = clone.x`, `hero.y = clone.y`, and controllers are disabled.
- Given the attach animation finishes, then `global.controlersEnabled = true` is restored.

**Related Systems:** Clone System, Animation System  
**Related Entities:** Hero (`Obj_hero`), Clone (`Obj_clone`)

**Evidence Found:**
- `scripts/Script_climb/Script_climb.gml`

**Notes / Open Questions:**
- The attachment only snaps the hero once — there is no continuous "riding" logic observed in the climb script. The hero is placed at the clone's position and then the controllers disable while the animation plays. After the animation, the hero is at whatever position they ended up at, not necessarily still on the clone. Needs play-testing to confirm.

---

### FR-006 — Hero Shooting

**Description:** The hero must be able to fire projectiles aimed at the mouse cursor or gamepad right stick.

**Expected Behavior:**
- Holding `Right Mouse Button` / **Right Trigger (RT / `gp_shoulderrb`)** fires bullets.
- Fire rate: 1 bullet every 5 frames.
- Bullets are aimed from the hero's position toward the mouse (`mouse_x`, `mouse_y`) or right analog stick direction.
- Hero bullets have `damagetohero = false` — they cannot kill the hero.
- Hero bullets travel at speed 3 in the aimed direction.
- Bullets are destroyed upon hitting any `global.Solids` or `global.FxItems` object.
- On destruction, the bullet plays an explosion animation before being removed.

**Acceptance Criteria:**
- Given `shootingEnabled = true`, when RMB is held, then a bullet spawns every 5 frames aimed at the mouse.
- Given a bullet hits a Solid, then `isdead = true` and the destruction animation plays.
- Given shooting is enabled, then `bullet.damagetohero = false` for all hero-fired bullets.

**Related Systems:** Shooting System, Bullet System  
**Related Entities:** Hero (`Obj_hero`), Bullet (`Obj_bullet`), Solids (block objects)

**Evidence Found:**
- `scripts/Script_shooting/Script_shooting.gml`
- `objects/Obj_bullet/Create_0.gml`
- `objects/Obj_bullet/Step_0.gml`

---

### FR-007 — Clone Shooting

**Description:** Clones must fire bullets using the same input as the hero, but those bullets are lethal to the hero.

**Expected Behavior:**
- When the player holds RMB / RT, clones also fire bullets at the same aim target (mouse or right stick).
- Clone bullets have `damagetohero = true`.
- Clone bullets do NOT fire if the clone's position overlaps the hero's position (`!instance_place(x,y,Obj_hero)`).
- Clone fire rate: 1 bullet every 5 frames (same as hero).

**Acceptance Criteria:**
- Given a clone exists and RMB is held, then the clone fires a bullet with `damagetohero = true`.
- Given the clone is at the same position as the hero, then the clone does not fire.
- Given a clone bullet hits the hero, then the hero enters the Death state.

**Related Systems:** Shooting System, Clone System, Death System  
**Related Entities:** Clone (`Obj_clone`), Bullet (`Obj_bullet`), Hero (`Obj_hero`)

**Evidence Found:**
- `scripts/Script_shooting_clone/Script_shooting_clone.gml`
- `scripts/Script_destroyed_by_bullet_hero/Script_destroyed_by_bullet_hero.gml`

---

### FR-008 — Hero Death and Level Reset

**Description:** When the hero dies, all clones are destroyed and the hero resets to its spawn position.

**Expected Behavior:**
- Death triggers when: (a) `y > room_height`, (b) hero overlaps `global.damageItems`, or (c) hero is hit by a bullet with `damagetohero = true`.
- On death: `global.controlersEnabled = false`, hero plays death animation (`Spr_hero_cloning_damage`), all clones are ordered to self-destruct (`Obj_clone.destroyclones = true`).
- After the death animation completes (frame ≥ 13), the hero returns to `initialX`, `initialY` and resumes the `Moving` state.
- Keys that were grabbed reset to their initial positions on hero death.
- Recording is forcibly stopped on death.

**Acceptance Criteria:**
- Given the hero falls below `room_height`, then the Death state is entered.
- Given the hero touches a `damageItems` object, then the Death state is entered.
- Given the death animation reaches frame 13, then `x = initialX`, `y = initialY` and play resumes.
- Given the hero dies while recording, then recording stops and no clone is created.

**Related Systems:** Death System, Clone System, Recording System  
**Related Entities:** Hero (`Obj_hero`), Clone (`Obj_clone`), Key (`Obj_keys`)

**Evidence Found:**
- `scripts/Script_move_state/Script_move_state.gml`
- `scripts/Script_cloning/Script_cloning.gml`
- `scripts/Script_destroyed_by_bullet_hero/Script_destroyed_by_bullet_hero.gml`
- `objects/Obj_hero/Step_0.gml` (Death state case)
- `objects/Obj_keys/Step_0.gml` (key reset on death)

---

### FR-009 — Exit Door and Level Completion

**Description:** The hero must reach and interact with an exit door to complete the level.

**Expected Behavior:**
Two door types exist (`DoorType` enum):

- **Proximity Door:** Opens automatically when the hero is within 32px. Hero must press `W` / Gamepad face button 4 (Y/Triangle) while overlapping the open door and not recording. Level transition begins.
- **Effectiveness Door:** Opens only when `global.effectivness >= reqEffectivness`. Same interaction required. If effectiveness drops below the threshold, the door closes again.

On exit:
- `Obj_tutorial_manager.Exit_anim = true` is triggered.
- `global.controlersEnabled = false`.
- Level progress is saved via `Script_save_progress()`.

**Acceptance Criteria:**
- Given a Proximity door and the hero is within 32px, then the door opens.
- Given an open door, when the hero presses `W` and is not recording, then the exit sequence begins.
- Given an Effectiveness door and `effectivness < reqEffectivness`, then the door remains closed.

**Related Systems:** Door System, Progression System  
**Related Entities:** Door (`Obj_door`), Hero (`Obj_hero`), Tutorial Manager (`Obj_tutorial_manager`)

**Evidence Found:**
- `objects/Obj_door/Step_0.gml`
- `objects/Obj_door/Create_0.gml`

---

### FR-010 — Collectible Keys

**Description:** Levels contain collectible keys that contribute to the rating score.

**Expected Behavior:**
- Keys float in their initial position until the hero overlaps them.
- On contact, the key enters the `Grabbed` state and follows the hero.
- When grabbed and the hero is moving, the key trails behind the hero's movement direction at a 16px offset.
- On hero death, all grabbed keys reset to their initial positions.

**Acceptance Criteria:**
- Given the hero overlaps a key, then `grabbed = true` and the key follows the hero.
- Given the hero dies, then all keys return to `initialx`, `initialy`.

**Related Systems:** Collectible System, Rating System  
**Related Entities:** Key (`Obj_key`, `Obj_keys`), Hero (`Obj_hero`)

**Evidence Found:**
- `objects/Obj_keys/Step_0.gml`
- `scripts/Script_grab_keys/Script_grab_keys.gml`

---

### FR-011 — Level Rating System

**Description:** Each level tracks up to 4 performance criteria, each worth 1 rating point. Total maps to a medal.

**Rating Criteria (per level):**
1. **Keys:** All required keys in the level are collected.
2. **Cameras:** All security cameras (`Obj_key_generator` / `Obj_camera` collectibles) are collected/destroyed.
3. **Clone efficiency:** The hero used the maximum number of clones allowed for that level (`global.current_clones == global.max_clones_AX`).
4. **Time:** The level was completed under `time_to_beat_AX` milliseconds (default: 10,000ms for all A levels in current build).

**Medal Mapping:**
- 0 pts → No medal
- 1 pt → C
- 2 pts → B
- 3 pts → A
- 4 pts → S

**Acceptance Criteria:**
- Given all keys are collected and the level is exited, then `rating_AX += 1` and the key criterion locks.
- Given all cameras are found and the level is exited, then `rating_AX += 1`.
- Given `current_clones == max_clones_AX`, then `rating_AX += 1`.
- Given the completion time is under `time_to_beat_AX`, then `rating_AX += 1`.
- Each criterion locks once granted — it cannot be awarded again in the same save.

**Related Systems:** Rating System, Save System  
**Related Entities:** Game Manager (`Obj_game_manager`), Tutorial Manager, Key, Camera

**Evidence Found:**
- `scripts/Script_save_ratings/Script_save_ratings.gml`
- `objects/Obj_game_manager/Create_0.gml`

**Notes / Open Questions:**
- `time_to_beat_AX = 10*1000` (10 seconds) is a placeholder value for all 20 A-levels. Actual target times per level have not been individualized yet.
- The camera criterion references `global.CamNumber[]` but the `Obj_key_generator` / camera objects need further analysis to confirm the exact collection mechanic.

---

### FR-012 — Quantum Shift

**Description:** The hero can trigger a special mode that randomizes all movement physics.

**Expected Behavior:**
- Pressing key `1` while `controlersEnabled = true` and state is `Moving` triggers `PlayerState.StartQuantum`.
- The screen fades to black over time (`roomFade` increases to 1.0).
- After 15 frames, the screen fades back in.
- On fade-in completion, new random values are assigned:
  - `GravityMeter`: random between 0.03 and 1.15, must differ from current by ≥ 0.2.
  - `JumpSpeedMeter`: random integer between -12 and -1.
  - `RunSpeedMeter`: random integer between 1 and 15.
- Control is restored after the transition.

**Acceptance Criteria:**
- Given the hero is in Moving state, when `1` is pressed, then StartQuantum begins.
- Given the quantum cycle completes, then `GravityMeter`, `JumpSpeedMeter`, `RunSpeedMeter` all have new values differing from their previous ones.

**Related Systems:** Quantum System, Physics System  
**Related Entities:** Hero (`Obj_hero`)

**Evidence Found:**
- `objects/Obj_hero/KeyPress_49.gml`
- `objects/Obj_hero/Step_0.gml` (Quantum states)

**Notes / Open Questions:**
- It is unclear whether the Quantum Shift is a permanent game feature or a debug/prototype mechanic. The flag `global.shiftingEnabled` exists but no guard was observed in the KeyPress event. Needs validation.

---

### FR-013 — Destructible Objects

**Description:** Certain blocks and objects can be destroyed by bullets.

**Expected Behavior:**
- `Obj_desctructible` and `Obj_desctructible_transpartent` play a destruction animation and are removed when hit by a bullet with `mortal = true`.
- The `mortal` flag on bullets is set to `true` after 4 frames (Alarm 1 in `Obj_bullet`).
- This means point-blank shots may not destroy blocks — there is a small delay before bullets become lethal to destructibles.

**Acceptance Criteria:**
- Given a bullet with `mortal = true` hits a destructible block, then the block plays its destroy animation and is removed.
- Given a bullet is spawned, when 4 frames pass, then `mortal = true`.

**Related Systems:** Bullet System, Destructible System  
**Related Entities:** Bullet (`Obj_bullet`), Destructible (`Obj_desctructible`, `Obj_desctructible_transpartent`)

**Evidence Found:**
- `objects/Obj_bullet/Create_0.gml` (alarm[1] = 4)
- `scripts/Script_destroyed_by_bullet/Script_destroyed_by_bullet.gml`
- `objects/Obj_desctructible/Step_0.gml`

---

### FR-014 — Global Capability Flags

**Description:** All major gameplay systems can be enabled or disabled globally, enabling tutorial gating and feature control.

**Flags (all initialized `true` in `Obj_game_manager`):**
- `global.controlersEnabled` — all player input
- `global.movingEnabled` — horizontal movement
- `global.jumpingEnabled` — jumping
- `global.shootingEnabled` — hero and clone shooting
- `global.cloningEnabled` — clone recording
- `global.shiftingEnabled` — quantum shift
- `global.visorEnabled` — visor mechanic (unconfirmed)
- `global.radarEnabled` — radar mechanic

**Acceptance Criteria:**
- Given `global.jumpingEnabled = false`, when the player presses Space, then no jump occurs.
- Given `global.shootingEnabled = false`, then neither hero nor clone can fire bullets.

**Related Systems:** All gameplay systems  
**Related Entities:** Game Manager (`Obj_game_manager`), Hero (`Obj_hero`)

**Evidence Found:**
- `objects/Obj_game_manager/Create_0.gml`
- `scripts/Script_move_state/Script_move_state.gml`
- `scripts/Script_shooting/Script_shooting.gml`

---

### FR-015 — Save and Progression System

**Description:** Level completion, rating scores, keys, cameras, times, and clone counts are persisted via INI files.

**Persistence files:**
- `levels_1.ini` — which levels are unlocked
- `keys.ini` — key collection state
- `cams.ini` — camera collection state
- `times.ini` — best completion times per level
- `clones.ini` — clone count used per level
- `ratings.ini` — rating score and individual criterion locks per level

**Behavior:**
- On level exit, `Script_save_progress()` is called, which writes all relevant data for the current room.
- Each rating criterion is "locked" once awarded so it cannot be double-counted.
- Best times are only updated if the new time is lower than the stored time.

**Evidence Found:**
- `scripts/Script_save_progress/Script_save_progress.gml`
- `scripts/Script_save_ratings/Script_save_ratings.gml`

---

---

### FR-016 — Skin System (Liberation Screen)

**Estado:** ❌ Pendiente de implementación

**Description:** The player can unlock cosmetic skins for the hero. Skins are purchased using keys and cameras collected across all levels. The skin selection and purchase screen is accessed via the **Liberation** option in the pause menu. Skins are purely cosmetic — they do not affect gameplay, stats, or clone behavior.

**Context:**
The game currently tracks key and camera collection per level as boolean arrays (`global.KeyNumber[]`, `global.CamNumber[]`). These arrays record WHICH items were collected, but do not accumulate a spendable total. A new **wallet system** is required — `global.key_wallet` and `global.cam_wallet` — that independently tracks the total number of keys and cameras the player has available to spend. Collecting a key or camera credits the wallet once (on the first collection). Spending on a skin debits the wallet. Rating and per-level completion data are **never affected** by skin purchases.

**Expected Behavior:**

1. The player opens the pause menu (Escape / Start) during any level.
2. The player navigates to "Liberation" and confirms (gp_face1 / click).
3. The game opens the Liberation screen — a dedicated UI showing available skins, their prices, and the player's current wallet (keys and cameras).
4. The player can scroll or navigate through available skins.
5. Selecting a skin the player can afford shows a "Buy" confirmation.
6. On confirmation: wallet is debited, skin is unlocked, and optionally equipped immediately.
7. Previously unlocked skins can be selected and equipped for free at any time.
8. The player can return to the paused game without buying anything.

**Wallet Rules:**
- `global.key_wallet` accumulates by +1 every time a key is collected **for the first time** (not on repeat runs of the same level). Reset protection: if a key was already counted in the wallet (`locked_key_wallet_AX_N = true`), it is not double-credited.
- `global.cam_wallet` follows the same rule for cameras.
- Both wallets persist in a new save file: `wallet.ini`.
- Skin unlock state persists in a new save file: `skins.ini`.
- `global.equipped_skin` (integer, index) persists between sessions.

**Skin Pricing Tiers:**

| Tier | Name | Cost | Description |
|---|---|---|---|
| 1 | Common | 5 🔑 | Basic color variants. Accessible in early game. |
| 2 | Uncommon | 10 🔑 + 5 📷 | Stylized variants. Requires mixed collection. |
| 3 | Rare | 10 🔑 + 15 📷 | Distinctive designs. Reward camera-focused play. |
| 4 | Epic | 25 🔑 + 15 📷 | Elaborate skins. Requires significant level completion. |
| 5 | Legendary | 40 🔑 + 30 📷 | Unique skins. Only accessible near full game completion. |

**Pricing logic rationale:** The game has 40 levels. Keys reward platforming precision; cameras reward exploration and shooting skill. Using both currencies for higher-tier skins incentivizes players to develop all skills. Tier 1 is reachable in the first 3–5 levels. Tier 5 requires completing a large portion of both stages. No skin should be obtainable purely through key farming — all Tiers 2+ require cameras.

**Acceptance Criteria:**
- AC-016.1: Given a player has enough wallet funds, when they select a skin and confirm purchase, then the skin is unlocked, the wallet is debited, and the change persists after closing the game.
- AC-016.2: Given a player does not have enough funds, when they select a skin, then a "not enough keys/cameras" message is shown and no purchase occurs.
- AC-016.3: Given a skin is already unlocked, when the player selects it in the Liberation screen, then it equips immediately for free.
- AC-016.4: Given the player collects a key they have already collected (repeat level run), then `global.key_wallet` is NOT incremented again.
- AC-016.5: Given the player opens the Liberation screen and closes it without buying, then no state changes — the game resumes in pause exactly as before.
- AC-016.6: Given the player purchases a skin, then `global.KeyNumber[]`, `global.CamNumber[]`, and all rating data remain unchanged.
- AC-016.7: Given any number of skin purchases, then `global.key_wallet` and `global.cam_wallet` never go below 0.

**Related Systems:** Rating System (FR-010), Save/Persistence System (FR-015), Pause Menu (R-016)
**Related Entities:** Hero (E-001), Skin (new entity — see entities.md), Pause Button Liberation (E-013 area)

**New globals required:**
```gml
global.key_wallet          // Total spendable keys accumulated (integer)
global.cam_wallet          // Total spendable cameras accumulated (integer)
global.equipped_skin       // Index of currently equipped skin (integer, default 0)
```

**New save files required:**
- `wallet.ini` — key_wallet, cam_wallet
- `skins.ini` — per-skin unlock flags (`skin_0_unlocked`, `skin_1_unlocked`, etc.)

**Notes / Open Questions:**
- How many skins will exist in the first release? Minimum recommended: 2 Common, 2 Uncommon, 1 Rare, 1 Epic, 1 Legendary = 7 skins.
- Does equipping a skin during pause apply immediately (hero sprite changes on resume) or only on next level load?
- Should the Liberation screen be accessible from the main menu as well (not only from pause)?
- Are skins represented by full sprite replacements (`Spr_hero_*` variants) or by a color overlay system?

---

*Document generated by reverse engineering. All behaviors marked with [HYPOTHESIS] or noted in "Open Questions" require play-testing or further code analysis for confirmation.*
