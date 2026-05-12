# Squareheads — Agent Handoff Document

> **Methodology:** SDD — Specs Driven Design  
> **Last updated:** 2026-05-11  
> **Prepared by:** Claude (reverse engineering session)  
> **For:** Any subsequent agent (Claude, Codex, or other) picking up this project

---

## What This Project Is

**Squareheads** is a 2D platformer-puzzle game built in **GameMaker Studio 2 (GML)**. The player controls a square-shaped hero who escapes levels by creating looping clones of their own movement and using those clones as platforms, puzzle solvers, and cooperative shooters.

The game is currently a **functional prototype** with 43 playable levels (20 in Stage A, 20 in Stage B, plus 3 v1.20 continuation levels), a rating system, save persistence, and a boss. It does not yet have complete documentation, and several systems contain known debug artifacts and open design questions.

---

## Repository Structure

```
Squaredheads/
├── SQ_HD_18.yyp              ← GameMaker project file (root)
├── objects/                  ← All game objects (GML events per object)
│   ├── Obj_hero/             ← Player character (MOST IMPORTANT)
│   ├── Obj_clone/            ← Clone entity (MOST IMPORTANT)
│   ├── Obj_bullet/           ← Projectile
│   ├── Obj_door/             ← Level exit
│   ├── Obj_game_manager/     ← Global state, enums, level config
│   ├── Obj_tutorial_manager/ ← Level flow, exit handling, save trigger
│   ├── Obj_enemy/            ← Basic enemy
│   ├── Obj_Boss_1_Body/      ← Boss entity
│   └── ...
├── scripts/                  ← Shared GML functions
│   ├── Script_move_state/    ← Hero movement + all sub-calls
│   ├── Script_cloning/       ← Recording + clone spawn logic
│   ├── Script_shooting/      ← Hero bullet firing
│   ├── Script_shooting_clone/← Clone bullet firing
│   ├── Script_save_progress/ ← INI save system
│   ├── Script_save_ratings/  ← Per-criterion rating save
│   └── ...
├── rooms/                    ← Level rooms (Rm_A1..Rm_A20, Rm_B1..Rm_B20, Rm_V120_1..Rm_V120_3, menus)
├── sprites/                  ← All sprite assets
├── fonts/                    ← Fnt_textbox, Fnt_timer, Small
├── sounds/                   ← Audio assets
├── tilesets/                 ← Ts_tutorial, Ts_tutorial_2
└── docs/                     ← SDD documentation (this folder)
```

---

## Core Mechanics Summary

### 1. Hero Movement
- WASD / Gamepad left stick / D-pad
- Jump: Space / Face 1 (`gp_face1`)
- Dash (hover): Shift / **Right Bumper RB** (`gp_shoulderr`) — nullifies gravity for 30 frames while moving
- Gravity: 0.09/frame, Jump: -4, Run: 4 px/frame (all in `global.*Meter` vars)

### 2. Clone Recording & Playback
- **Start recording:** Hold LMB / **Left Trigger LT** (`gp_shoulderlb`) → hero records `[x, y, xSpeed]` per frame into a `ds_list`
- **Stop recording:** Release → `Obj_clone` spawns at the **last recorded position**
- **Playback:** Clone ping-pongs through the recorded data list (plays forward → hits end → reverses → hits start → repeats)
- **Clone as platform:** Hero can stand on clone and be carried by its movement delta
- **Clone as shooter:** Clone fires bullets (lethal to hero) whenever the player holds the fire button
- **Attach:** `E` / **Left Bumper LB** (`gp_shoulderl`) snaps hero to clone position, disabling controls during animation

### 3. Shooting
- Hero fires: RMB / **Right Trigger RT** (`gp_shoulderrb`) → `Obj_bullet` with `damagetohero = false`
- Clone fires: same input → `Obj_bullet` with `damagetohero = true` (kills hero)
- Bullets are NOT mortal (to destructibles) for first 4 frames
- `Obj_receiver` absorbs bullets without effect

### 4. Death
- Triggered by: falling out of room, touching `damageItems`, clone bullet hitting hero
- In-level reset (no room restart): hero returns to `initialX/Y`, all clones destroyed, keys reset
- Death animation plays before reset (frame 13 = reset trigger)

### 5. Level Exit
- `Obj_door` — Two types: Proximity (opens near hero) and Effectiveness (requires `global.effectivness`)
- Press `W` / Gamepad Y while overlapping open door and NOT recording
- Triggers `Exit_anim`, saves progress

### 6. Rating System
- 4 criteria per level: Keys collected, Cameras collected/destroyed, Clone count == max, Time under target
- Each criterion: +1 point, locked once earned, persisted in `ratings.ini`
- Medal: 0=None, 1=C, 2=B, 3=A, 4=S

---

## Global State Variables (Key ones)

All declared in `Obj_game_manager/Create_0.gml`:

```gml
global.controlersEnabled    // Master input toggle
global.shootingEnabled      // Bullet system toggle
global.jumpingEnabled       // Jump toggle
global.cloningEnabled       // Recording toggle (not fully guarded in code)
global.Solids[]             // Collidable objects array
global.damageItems[]        // Objects that kill the hero
global.FxItems[]            // Objects that stop bullets (Obj_receiver)
global.effectivness         // Effectiveness door counter — incremented by Obj_receiver (Filled state) and Obj_powercell (contact); decremented on timeout or door exit
global.current_clones       // Live clone count tracker
global.sc_rooms[]           // Array of room references [Rm_A1..Rm_B20, Rm_V120_1..Rm_V120_3]
global.sc_unlocked[]        // Level unlock flags
```

---

## Known Issues and Open Questions

### Critical (needs resolution before evolving the game)

| ID | Issue | Location |
|---|---|---|
| ~~OQ-001~~ | ~~What increments `global.effectivness`?~~ | **RESOLVED:** Three sources confirmed — `Obj_receiver` (multi-phase bullet accumulator, 4 phases → Filled → +1), `Obj_powercell` (hero or clone contact → +1, alarm-based timeout → -1), `Obj_receiver_boss_1` (boss variant, same phase logic). Decremented on timeout or powercell expiry. Reset to 0 on Effectivness door exit. |
| ~~OQ-002~~ | ~~Is there a max-clone enforcement at spawn?~~ | **RESOLVED:** No spawn guard exists. `global.current_clones` is tracked for rating purposes only (`current_clones == max_clones_AX` → +1 rating point). The player can create unlimited clones regardless of `max_clones_AX`. The limit is a design criterion, not a gameplay restriction. |
| OQ-003 | Debug `game_restart()` on key `0` in production | `Obj_hero/Keyboard_48.gml` |
| OQ-004 | Debug `show_message()` in A1 time save | `Script_save_ratings.gml` line ~40 |
| ~~OQ-005~~ | ~~Dash and Shoot share gamepad button~~ | **RESOLVED:** Dash = RB (`gp_shoulderr`), Shoot = RT (`gp_shoulderrb`) — buttons are distinct |

### Design Questions (needs product decision)

| ID | Question | Context |
|---|---|---|
| DQ-001 | Is Quantum Shift (key `1`) a final feature or prototype? | `Obj_hero/KeyPress_49.gml` |
| DQ-002 | What are the actual target times per level? Currently all 10,000ms | `Obj_game_manager/Create_0.gml` |
| ~~DQ-003~~ | ~~What is `Obj_hero_cloning`? Different from `Obj_clone`?~~ | **RESOLVED + DELETED:** Stub object with no events and no references in scripts/rooms. Not a functional clone variant. Removed in T-019. |
| ~~DQ-004~~ | ~~What is `Obj_future_hero`?~~ | **RESOLVED + DELETED:** Leftover from an earlier version of the game. Non-functional, no active role. Object directory removed from project. Reference removed from `SQ_HD_18.yyp`. |
| ~~DQ-Liberation~~ | ~~What does the Liberation button do?~~ | **RESOLVED:** Skin shop. Players buy cosmetic hero skins using keys (`global.key_wallet`) and cameras (`global.cam_wallet`). Spec in FR-016. Implementation tasks: T-031, T-032, T-033, T-034. |
| ~~DQ-005~~ | ~~What do `Obj_block_*_fake` objects do?~~ | **RESOLVED:** Fully passthrough — hero, clones, and bullets pass through them. Not in `global.Solids`. Visual-only geometry used for decorative level structure. |
| DQ-006 | What is `global.effectivness` and which game element changes it? | `Obj_door/Step_0.gml` |

### Technical Debt

| ID | Issue |
|---|---|
| TD-001 | `Script_collision_checking` has commented-out movement lines — possible logic conflict |
| TD-002 | Multiple unstuck scripts run sequentially — potential jitter |
| TD-003 | Rating criterion locks use `ini_write_real` inside tight conditions — may cause partial writes |
| ~~TD-004~~ | ~~Alarm events on `Obj_hero` (Alarm_4, Alarm_5) have unknown purpose~~ **RESOLVED:** Both events were empty placeholders with no `alarm[4]`/`alarm[5]` references. Removed in T-018. |
| TD-005 | `Obj_BigRobo_lazer` has only a `.yy` file, no GML events — incomplete object |
| TD-006 | Eight language flags initialized but only Spanish is active — localization incomplete |
| TD-007 | `Obj_powercell/Create_0.gml` declares `enum State` locally — violates convention (enums must live in `Obj_game_manager/Create_0.gml`) |
| TD-008 | `Obj_powercell` uses `cellDuration` without defining it in `Create_0` — value origin unclear (room instance creation? parent object?) |

---

## What Has NOT Been Analyzed

The following areas were identified but not fully reverse-engineered in this session:

- **Boss system (partial):** `Obj_Boss_1_Body` state machine confirmed (Shielded → Vulnerable → Damaged → Dropping → Death), HP thresholds at 500 and 250, `requiredEn` changes per phase. `Obj_Boss_1_eye` and `Obj_bullet_boss` not read in full. `Obj_BigRobo_lazer` has no GML events (TD-005).
- **Camera system:** `Obj_camera` — smooth follow or snap behavior not confirmed.
- **Pause system:** `Script_pause_system` called every step from tutorial manager — content not read.
- **Power-up system (resolved):** `Obj_powercell` fully confirmed — Disabled/Activated state machine, contact increments `global.effectivness`, `cellDuration` alarm decrements it, has own floor guard. `Obj_powerup_jump` and `Obj_powerup_shoot` were incomplete stubs (never set any global flag) — **both deleted** from project (T-016).
- **Radar system:** `Script_spawn_bells` — what do bells do in the level?
- **Cinematic system:** `Obj_cinematic1_manager` — how the intro cinematic works.
- **Fake blocks:** `Obj_block_*_fake` — do they act as passthrough, toggleable, or visual-only?
- ~~**`Obj_future_hero`**~~ — **DELETED.** Non-functional leftover from an older build. Removed from project.
- **Enemy AI:** `Script_move_state_enemy_1` — content not read in full.
- **Stage B levels (Rm_B1–Rm_B20):** Level structure, new mechanics introduced, difficulty curve.
- **v1.20 levels (Rm_V120_1–Rm_V120_3):** Three added continuation levels after `Rm_B20`. `Rm_B20` completion opens a proximity door to `Rm_V120_1`; the new rooms chain `Rm_V120_1 -> Rm_V120_2 -> Rm_V120_3`.

---

## How to Continue This Work

### For documentation tasks
1. Read `docs/requirements.md` for the current requirement set.
2. Pick any "Open Questions" from requirements or systems and investigate the relevant script.
3. Update the relevant document and log the finding in `changelog.md`.

### For implementation tasks
1. Start with a spec in `requirements.md` or `game_rules.md`.
2. Confirm the current behavior against the code.
3. Only then modify code — and log the change in `changelog.md`.
4. Update `agent_handoff.md` after significant changes.

### Recommended next analysis targets (priority order)
1. Confirm or deny max-clone enforcement (OQ-002) — affects core rating mechanic.
2. Find the `global.effectivness` incrementor (OQ-001) — needed to understand Effectiveness doors.
3. Read `Script_move_state_enemy_1` — needed for enemy documentation.
4. Read `Script_pause_system` — needed for full UX flow.
5. Read and analyze `Obj_future_hero` — may reveal a major unconfirmed mechanic.
6. Analyze `Obj_block_*_fake` Step_0 events — needed for entities.md.

---

## Environment

- **Engine:** GameMaker Studio 2
- **Language:** GML (GameMaker Language)
- **Project file:** `SQ_HD_18.yyp`
- **Platform target:** Unknown (desktop assumed)
- **Save format:** INI files (local, editable)
- **Input:** Keyboard + Mouse, Xbox-style gamepad (device 0)
- **Language support:** Spanish (active), English, Chinese, Japanese, Russian, French, German, Italian (infrastructure only)

---

*This document should be updated after every significant development or documentation session.*
