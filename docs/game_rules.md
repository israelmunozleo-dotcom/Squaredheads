# Squareheads — Game Rules

> **Methodology:** SDD — Specs Driven Design  
> **Status:** Base document generated via reverse engineering (2026-05-11)  
> **Source:** GML scripts and object events in the GameMaker Studio 2 project

---

## R-001 — Movement Rules

- **R-001.1** The hero moves at `runSpeed = 4` pixels per step horizontally.
- **R-001.2** Gravity is `0.09` per step (added to `ySpeed` every frame when airborne).
- **R-001.3** Jump initial velocity is `jumpSpeed = -4`.
- **R-001.4** If the player releases the jump button while ascending and `ySpeed < jumpSpeed / 2`, then `ySpeed` is clamped to `jumpSpeed / 2` (variable jump height).
- **R-001.5** If the player presses `S` / down-stick while airborne, an additional gravity increment is applied (fast-fall behavior).
- **R-001.6** The hero carries the xSpeed and ySpeed of any clone directly beneath them (`place_meeting(x, y+1, Obj_clone)`).
- **R-001.7** The hero cannot move through `global.Solids`: `[Obj_block, Obj_big, Obj_block_mid, Obj_block_big, Obj_block_Lshape]`.
- **R-001.8** Pressing `Shift` / **Right Bumper (RB / `gp_shoulderr`)** while moving horizontally sets `ySpeed = 0` and `gameGrav = 0` for 30 frames (dash-hover mechanic).

---

## R-002 — Clone Recording Rules

- **R-002.1** Recording begins when the player holds `Left Mouse Button` / Gamepad LB. Only one recording session can be active at a time.
- **R-002.2** Every frame during recording, the hero's `[x, y, xSpeed]` is appended to `recorded_data` as an array entry in a `ds_list`.
- **R-002.3** Recording is capped at `FPS * 5` frames (5 seconds at current game speed).
- **R-002.4** Recording is forcibly terminated — without creating a clone — if: (a) the hero's `y > room_height`, or (b) the hero overlaps a `damageItem`.
- **R-002.5** Releasing the record button (while valid data exists) creates a clone at the **last recorded position**.
- **R-002.6** The clone receives a full copy of the `recorded_data` list.
- **R-002.7** The hero's `xSpeed` and `ySpeed` are zeroed when recording ends.
- **R-002.8** Recording cannot begin or continue when `global.controlersEnabled = false`.

---

## R-003 — Clone Playback Rules

- **R-003.1** The clone begins playback from the last recorded frame and immediately reverses (plays backward first).
- **R-003.2** The clone moves forward through the data list until reaching the last index, then reverses to index 0, creating a continuous **ping-pong loop**.
- **R-003.3** The clone sets `x` and `y` directly to recorded values — it does not compute physics independently.
- **R-003.4** The clone's `xSpeed` and `ySpeed` are computed per-frame as position deltas (`x - xprevious`, `y - yprevious`) for physics-compatible interactions.
- **R-003.5** Clones also execute `Script_shooting_clone()` every step — they are always capable of firing.
- **R-003.6** Clones **increment** `global.current_clones` on creation and **decrement** it on destruction. The counter cannot go below 0.

---

## R-004 — Clone Destruction Rules

- **R-004.1** A clone enters its destruction sequence when `destroyclones = true` OR when `destroyed = true`.
- **R-004.2** A clone is destroyed when: (a) it overlaps a `damageItem` or `y >= room_height`, (b) it is hit by a bullet with `mortal = true`, (c) the hero dies (hero propagates `destroyclones = true`).
- **R-004.3** Destruction plays the `Spr_hero_cloning_damage` animation. When the animation reaches frame 4, `instance_destroy()` is called and `global.current_clones` is decremented.
- **R-004.4** The clone plays a destruction sound (`Snd_block_destroyed`) on removal.

---

## R-005 — Shooting Rules (Hero)

- **R-005.1** The hero fires one bullet every 5 frames while RMB / **Right Trigger (RT / `gp_shoulderrb`)** is held and `global.shootingEnabled = true`.
- **R-005.2** Bullets are aimed at `mouse_x, mouse_y` (keyboard+mouse) or the direction of the right analog stick (gamepad).
- **R-005.3** Hero bullets have `damagetohero = false`. They cannot kill the hero.
- **R-005.4** Hero bullets have `mortal = false` for the first 4 frames (Alarm 1). After 4 frames, `mortal = true` — enabling them to destroy destructible objects.
- **R-005.5** Bullets travel at speed 3 per frame in a straight line.
- **R-005.6** Bullets are destroyed on contact with `global.Solids` or `global.FxItems`.
- **R-005.7** When a bullet hits a boundary (`x < 0`, `x > room_width`, `y < 0`, `y > room_height`) or a Solid/FxItem, it switches to a destruction animation and `speed = 0.1`. It is removed after reaching animation frame 15.
- **R-005.8** `Obj_receiver` acts as a bullet stopper (`global.FxItems[0]`) — bullets are destroyed on contact but do not damage other objects.

---

## R-006 — Shooting Rules (Clones)

- **R-006.1** Clones fire bullets whenever the player holds RMB / **RT** (`gp_shoulderrb`) and `global.shootingEnabled = true`.
- **R-006.2** Clone bullets have `damagetohero = true`. They are lethal to the hero.
- **R-006.3** A clone does NOT fire if its position overlaps the hero's position (`instance_place(x, y, Obj_hero)` returns true). This prevents instant self-kill at clone spawn.
- **R-006.4** Clone fire rate is identical to the hero: 1 bullet every 5 frames.
- **R-006.5** Clone bullets are aimed at the same target as hero bullets (mouse or right stick) — they share the same aim logic.

---

## R-007 — Hero Death Rules

- **R-007.1** Death is triggered by any of the following conditions:
  - `y > room_height` (fell out of the level)
  - `place_meeting(x, y, global.damageItems)` — contact with laser beam, boss body, or boss bullet
  - Hit by a bullet where `damagetohero = true` (clone-fired bullet)
- **R-007.2** On death: `global.controlersEnabled = false`, recording stops immediately, all existing clones receive `destroyclones = true`.
- **R-007.3** The hero plays the `Spr_hero_cloning_damage` death animation.
- **R-007.4** When the death animation reaches frame 13 or higher, the hero is returned to `initialX`, `initialY` and the `Moving` state resumes.
- **R-007.5** Keys grabbed by the hero reset to their initial positions on death.
- **R-007.6** Death does **not** trigger a room restart — it is an in-level reset to the spawn point.

---

## R-008 — Exit Door Rules

- **R-008.1** Two door types exist: `DoorType.Proximity` and `DoorType.Effectivness`.
- **R-008.2** A Proximity door opens when the hero comes within 32px. It closes again if the hero moves more than 33px away.
- **R-008.3** An Effectiveness door opens only when `global.effectivness >= reqEffectivness`. It closes if `effectivness` drops below the requirement.
- **R-008.4** To exit through an open door, the hero must: (a) be overlapping it, (b) press `W` / Gamepad Y, (c) NOT be currently recording.
- **R-008.5** On exit: `Obj_tutorial_manager.Exit_anim = true`, `global.controlersEnabled = false`, progress is saved.
- **R-008.6** `global.effectivness` is reset to 0 when exiting through an Effectiveness door.

---

## R-009 — Key Collection Rules

- **R-009.1** A key enters the `Floating` state when not grabbed and resets to floating if the hero dies.
- **R-009.2** A key transitions to `Grabbed` when the hero overlaps it (`instance_place`).
- **R-009.3** Once grabbed, the key trails behind the hero at 16px offset from the hero's center, aligned to the last movement direction.
- **R-009.4** If the hero's state is `Death`, all keys immediately reset to their `initialx`, `initialy`.

---

## R-010 — Rating Rules

- **R-010.1** Each level has up to 4 unlockable rating points, each worth +1.
- **R-010.2** The 4 criteria are: collect all keys, collect/destroy all cameras, use the maximum allowed clones, beat the target time.
- **R-010.3** Each criterion can only be awarded once per save (`locked_*` flags prevent double-counting).
- **R-010.4** Ratings are saved immediately when each criterion is satisfied on level exit.
- **R-010.5** Medal assignment: 0 pts = no medal, 1 pt = C, 2 pts = B, 3 pts = A, 4 pts = S.
- **R-010.6** Target time defaults to `10,000ms` for all A-series levels (placeholder — needs individualization).
- **R-010.7** Clone count criterion: the player must have used exactly `max_clones_AX` clones to earn this point.

---

## R-011 — Global Flag Rules

- **R-011.1** When `global.controlersEnabled = false`, all hero input is ignored (movement, jump, shoot, clone).
- **R-011.2** When `global.shootingEnabled = false`, neither the hero nor clones can fire.
- **R-011.3** When `global.jumpingEnabled = false`, the Space / face button jump input is ignored.
- **R-011.4** All flags default to `true` at game start (set in `Obj_game_manager/Create_0.gml`).
- **R-011.5** Flags are set to `false` during cinematics, death, exit animations, and when the hero attaches to a clone.

---

## R-012 — Quantum Shift Rules

- **R-012.1** Pressing `1` while in `PlayerState.Moving` and `controlersEnabled = true` initiates the Quantum Shift.
- **R-012.2** During the shift: the screen fades to black, then fades back. Total duration: ~15 frames at full black + fade time.
- **R-012.3** After the fade: `GravityMeter`, `JumpSpeedMeter`, and `RunSpeedMeter` are randomized. New gravity must differ from old by at least `0.2`.
- **R-012.4** Physics values are applied globally — clones spawned after the shift inherit the new values.
- **R-012.5** Clones spawned before the shift retain the physics at their time of creation (they use direct position replay, not live physics).

---

## R-013 — Collision Rules

- **R-013.1** Horizontal and vertical collision with `global.Solids` is resolved step-by-step (1px per step via `Script_move_with_collision`).
- **R-013.2** On horizontal collision, `xSpeed = 0`. On vertical collision, `ySpeed = 0`.
- **R-013.3** The hero also resolves unstuck logic for `Obj_desctructible` via `Script_GetUnstuck_special`.
- **R-013.4** When the hero is inside a clone while pressing a direction key, the game attempts to push the hero out 16px in the movement direction and resolves via `Script_GetUnstuck_clones`.

---

## R-014 — Enemy Rules

- **R-014.1** Enemies (`Obj_enemy`) begin in `EnemyState.Iddle` and move using `Script_move_state_enemy_1()`.
- **R-014.2** Enemies can be damaged — the `Script_enemy_health()` script is called every step.
- **R-014.3** When damaged, enemies enter `EnemyState.Damaged` and play a damage animation (5 frames), then return to `Iddle`.
- **R-014.4** Enemies use the same global physics values as the hero (`global.RunSpeedMeter`, `global.JumpSpeedMeter`, `global.GravityMeter`). This means Quantum Shift affects enemy movement too. *(Needs validation)*

---

## R-015 — Destructible Block Rules

- **R-015.1** `Obj_desctructible` and `Obj_desctructible_transpartent` are destroyed only by bullets with `mortal = true`.
- **R-015.2** The `mortal` flag on bullets becomes `true` 4 frames after the bullet is created.
- **R-015.3** Point-blank shots (within ~4 frames of travel) will not destroy blocks.
- **R-015.4** Fake block variants (`Obj_block_fake`, `Obj_block_big_fake`, `Obj_block_mid_fake`, `Obj_block_Lshape_fake`) are fully passthrough. The hero, clones, and bullets pass through them with no collision. They are not members of `global.Solids`. Their `Step_0.gml` exists but does not enforce collision. They function as visual-only geometry — decorative blocks that look solid but are not.

---

## R-016 — Pause System Rules

- **R-016.1** Pause is toggled by pressing `Escape` or gamepad Start, but only when `global.controlersEnabled = true`. Cannot be activated during death, cinematic, attach animation, or level transition.
- **R-016.2** On pause: `instance_deactivate_all(true)` freezes all instances except `Obj_tutorial_manager`. No movement, recording, shooting, or physics occurs while paused.
- **R-016.3** The pause menu contains 4 options: **Continue** (resume), **Retry** (full room restart), **Liberation** (not implemented), **BackToMenu** (return to level select).
- **R-016.4** Continue resumes the game without any state reset — the hero, clones, and timers pick up exactly where they were.
- **R-016.5** Retry calls `room_restart()` — a full room reload, not an in-level positional reset. All clones, keys, receivers, and timers are reset. `global.effectivness` is set to 0.
- **R-016.6** BackToMenu calls `audio_stop_all()`, resets `global.effectivness = 0`, and navigates to `Rm_Select_stage_1`.
- **R-016.7** Liberation (`ButtonTypePause.Liberation`) is navigable but has no confirm action — it is currently non-functional.
- **R-016.8** Pause button instances are never destroyed — only deactivated. They accumulate across pause cycles.

---

## R-017 — Receiver (Effectivness Accumulator) Rules

- **R-017.1** `Obj_receiver` has 5 states: Resting, Phase1, Phase2, Phase3, Filled. It advances through phases as bullet hits (`nHits`) accumulate against per-phase thresholds stored in `nHitsphase[]`.
- **R-017.2** When the receiver reaches the Filled state (`nHits >= nHitsphase[3]`), `global.effectivness` is incremented by 1.
- **R-017.3** Upon reaching Filled, an internal timer (`topduration`) starts. If it expires before the level resets, `global.effectivness` is decremented by 1 and the receiver returns to Resting.
- **R-017.4** When the hero dies, all active receivers that are in the Filled state decrement `global.effectivness` and reset to Resting.
- **R-017.5** `Obj_receiver_boss_1` follows identical phase/accumulation rules as `Obj_receiver`, but is attached to the boss body and feeds into the boss's Shielded → Vulnerable state transition rather than directly to a door.
- **R-017.6** The boss (`Obj_Boss_1_Body`) compares `global.effectivness` against `requiredEn` every step. When `effectivness >= requiredEn`, the boss transitions to Vulnerable (damageable). When it drops below, the boss returns to Shielded.
- **R-017.7** `requiredEn` changes at HP thresholds (confirmed at HP=500, HP=499, HP=250), requiring the player to charge the receiver more as the boss takes damage.

---

## R-018 — Power Cell Rules

- **R-018.1** When the hero or any active clone overlaps `Obj_powercell`, `global.effectivness` is incremented by 1 immediately.
- **R-018.2** On contact, a sound from the `global.TapQTA[]` array plays — the index progresses with each charge, providing auditory feedback about total effectivness level.
- **R-018.3** After a fixed duration (`cellDuration` frames), `global.effectivness` is decremented by 1. The powercell's contribution is temporary.
- **R-018.4** Multiple powercells can contribute simultaneously — each runs its own alarm and decrement independently.
- **R-018.5** A powercell can be triggered by either the hero or a clone, enabling cooperative puzzle designs where a clone holds the cell while the hero acts elsewhere.

---

## R-019 — Skin System Rules

**Estado:** ❌ Pendiente de implementación

- **R-019.1** Skins are cosmetic only. Equipping any skin produces no change to hero physics, clone behavior, shooting, death logic, or any gameplay variable.
- **R-019.2** The skin shop is accessed exclusively through the **Liberation** option in the pause menu. It is not accessible from the main menu or level select in this version.
- **R-019.3** Currency for purchasing skins comes from two independent wallets: `global.key_wallet` (keys) and `global.cam_wallet` (cameras). These wallets are separate from the per-level completion tracking arrays (`global.KeyNumber[]`, `global.CamNumber[]`).
- **R-019.4** `global.key_wallet` is incremented by 1 the first time a key is collected in a given level slot. Repeat runs of the same level do not re-credit the wallet. The first-collection flag is stored in `wallet.ini`.
- **R-019.5** `global.cam_wallet` follows the same first-collection-only rule for cameras.
- **R-019.6** Purchasing a skin debits the wallet immediately. If `key_wallet` or `cam_wallet` would go below 0, the purchase is rejected.
- **R-019.7** Wallets can never be negative: `global.key_wallet = max(0, global.key_wallet - cost)` and `global.cam_wallet = max(0, global.cam_wallet - cost)`.
- **R-019.8** Skin unlock state persists in `skins.ini`. A skin unlocked in one session is available in all future sessions.
- **R-019.9** Once a skin is unlocked, it can be equipped at any time in the Liberation screen for free (no additional cost to switch).
- **R-019.10** `global.equipped_skin` holds the index of the active skin and persists across sessions via `skins.ini`.

**Pricing table (canonical):**

| Tier | Keys (🔑) | Cameras (📷) | Minimum levels to afford |
|---|---|---|---|
| 1 — Common | 5 | 0 | ~2–3 levels |
| 2 — Uncommon | 10 | 5 | ~5–8 levels |
| 3 — Rare | 10 | 15 | ~10–15 levels |
| 4 — Epic | 25 | 15 | ~20–25 levels |
| 5 — Legendary | 40 | 30 | ~35–40 levels (near full completion) |

**Pricing logic rules:**
- **R-019.11** All Tier 1 skins cost keys only — no camera requirement. They are the entry point for players who have not developed shooting or camera-targeting skill yet.
- **R-019.12** All Tier 2 and above skins require both currencies. No skin above Tier 1 can be unlocked with keys alone.
- **R-019.13** Camera cost scales faster than key cost in higher tiers, rewarding camera-focused play (destroying or collecting cameras earns the harder currency).
- **R-019.14** The total cost of unlocking ALL skins must not exceed the total keys + cameras available across all 40 levels. This ensures a player who achieves perfect collection on all levels can afford the full catalog.

---

*All rules marked as needing validation should be tested in a running build before being considered final specifications.*
