# Squareheads — Entities

> **Methodology:** SDD — Specs Driven Design  
> **Status:** Base document generated via reverse engineering (2026-05-11)  
> **Source:** All objects in `/objects/` directory, GML scripts, and `Obj_game_manager/Create_0.gml`

---

## E-001 — Hero (`Obj_hero`)

**Role:** The player-controlled character. Central entity of all gameplay.

**Key Properties:**
| Property | Initial Value | Description |
|---|---|---|
| `initialX`, `initialY` | Set at room start | Spawn point for death reset |
| `xSpeed`, `ySpeed` | 0 | Current velocity |
| `runSpeed` | 4 | Horizontal movement speed |
| `jumpSpeed` | -4 | Vertical impulse on jump |
| `gameGrav` | 0.09 | Gravity per frame |
| `recording` | false | Whether movement is being recorded |
| `playback` | false | Unused on hero (used on clone) |
| `recorded_data` | ds_list | Buffer for recording clone data |
| `clone` | noone | Reference to currently active clone |
| `shoot_delay` | 0 | Fire rate cooldown |
| `doublejump` | false | Tracks dash state |
| `myState` | PlayerState.Moving | Current player state |
| `lastright`, `lastleft`, `lastup` | true/false/false | Last facing direction |
| `possessing` | false | Whether hero is attached to a clone |
| `possess_target` | noone | Reference to possessed clone |
| `radar` | false | Radar toggled state |

**States (`PlayerState` enum):**
- `Iddle` — (declared, not yet used in observed code)
- `Moving` — Normal gameplay; all controls active
- `Jumping` — (declared, not yet used in observed code)
- `StartQuantum` — Screen fading to black
- `Quantum` — Waiting at full black screen
- `FinishQuantum` — Fading back in and randomizing physics
- `Merge` — (declared, not yet used in observed code)
- `Death` — Playing death animation, no controls

**Events:**
- `Create_0`: Initializes all variables, creates `Obj_hero_eye`, sets global physics.
- `Step_0`: Runs recording buffer, dispatches state machine.
- `Draw_0`: Renders hero.
- `Alarm_0`: Stop recording timer (appears unused in current build).
- `Alarm_1`: Quantum waiting timer.
- `Alarm_2`: Radar off timer (60 frames).
- `Alarm_3`: Dash duration timer (30 frames).
- `Alarm_4`, `Alarm_5`: Removed after T-018. They contained only placeholder comments and no code referenced `alarm[4]` or `alarm[5]`.
- `KeyPress_49` (key `1`): Triggers Quantum Shift.
- `KeyPress_50` (key `2`): Triggers Radar.
- `Keyboard_48` (key `0`): Calls `game_restart()`.
- `Other_4`: Room start event (unknown content — needs investigation).

**Sprites used:** `Spr_hero`, `Spr_C1_hero`, `Spr_hero_cloning_damage`  
**Audio:** `Snd_walking`, `Snd_jump`, `Snd_hero_death`, `Snd_cloning`, `Snd_snap`, `Snd_quantumchange`, `Snd_radar`

---

## E-002 — Clone (`Obj_clone`)

**Role:** A replaying ghost of the hero's recorded movement. Acts as mobile platform, puzzle element, and indirect shooter.

**Key Properties:**
| Property | Initial Value | Description |
|---|---|---|
| `playback` | false → true | Whether replaying recorded data |
| `recorded_data` | ds_list (copied) | Movement sequence from hero |
| `playback_index` | last_index | Current position in data list |
| `playback_direction` | 1 (or -1) | Forward or backward traversal |
| `xSpeed`, `ySpeed` | computed per frame | Position delta from previous step |
| `shoot_delay` | 0 | Fire rate cooldown |
| `destroyclones` | false | Flag to trigger destruction |
| `destroyed` | false | Hit by lethal bullet |
| `effectivness` | 0 | Contribution to `global.effectivness` (purpose unclear) |

**Behavior:**
- Spawned at the last recorded position of the hero.
- Plays back in ping-pong loop (forward → reverse → forward…).
- Fires bullets aimed at mouse/stick using `Script_shooting_clone()`.
- Acts as a solid surface — hero can stand on it and be carried.
- Can be attached to via `Script_climb()` (snapping mechanic).
- Destroyed by damage items, falling out of room, bullet (mortal), or hero death.

**Events:**
- `Create_0`: Initializes playback state, increments `global.current_clones`.
- `Step_0`: Advances playback, calls `Script_shooting_clone()`, checks destruction conditions.
- `Alarm_0`: Empty in current build — purpose unknown.

**Sprites used:** `Spr_hero_cloning_damage` (during destroy animation)  
**Audio:** `Snd_block_destroyed`

---

## E-003 — Bullet (`Obj_bullet`)

**Role:** Projectile fired by hero or clone. Primary offensive and destructive tool.

**Key Properties:**
| Property | Initial Value | Description |
|---|---|---|
| `damagetohero` | false (hero) / true (clone) | Whether this bullet kills the hero |
| `mortal` | false | Whether this bullet destroys destructible blocks |
| `isdead` | false | Whether in destruction animation |
| `speed` | 3 | Travel speed |
| `direction` | set at creation | Aim direction in degrees |
| `myState` | GunState.State1 | Bullet state (gun power level?) |

**Lifecycle:**
- Created → `mortal = false` for first 4 frames → `mortal = true` from frame 4.
- Moves via `x += lengthdir_x(speed, direction)` per step.
- Destroyed when hitting Solids, FxItems, or room bounds.
- On destruction: switches to `Spr_bullet_destroyed`, scales up, destroyed at frame 15.

**States (`GunState` enum):** State1 through State5 (only State1 and State2 referenced, with different alarm timers).

**Audio:** `Snd_shoot` on creation.

---

## E-004 — Exit Door (`Obj_door`)

**Role:** Level exit. Triggered to complete the level.

**Key Properties:**
| Property | Initial Value | Description |
|---|---|---|
| `myType` | DoorType.Proximity or DoorType.Effectivness | Door behavior type |
| `myState` | Status.Closed | Open or closed |
| `reqEffectivness` | set per instance | Required global effectivness value |

**Types:**
- `DoorType.Proximity`: Opens when hero is within 32px. Closes when hero leaves.
- `DoorType.Effectivness`: Opens when `global.effectivness >= reqEffectivness`. Closes if it drops.

**Interaction:** Press `W` / Gamepad Y while overlapping an open door and not recording.

**Sprites used:** `Spr_door_opened`, `Spr_door_closed`

---

## E-005 — Key (`Obj_key` / `Obj_keys`)

**Role:** Collectible items used for rating scoring. Follow the hero when grabbed.

**Key Properties:**
| Property | Initial Value | Description |
|---|---|---|
| `grabbed` | false | Whether the hero is carrying this key |
| `initialx`, `initialy` | Set at room start | Reset position on hero death |
| `last_move_dir` | 0 | Direction the key trails from |

**States (`KeyState` enum):**
- `Floating` — Key waiting at its spawn position.
- `Grabbed` — Following the hero, trailing 16px behind movement direction.

**Reset behavior:** On hero death, `grabbed = false`, key returns to `initialx`, `initialy`.

---

## E-006 — Enemy (`Obj_enemy`)

**Role:** Mobile antagonist that can damage or block the hero.

**Key Properties:**
| Property | Initial Value | Description |
|---|---|---|
| `myState` | EnemyState.Iddle | Current enemy behavior state |
| `xSpeed`, `ySpeed` | 0 | Velocity |
| `runSpeed` | global.RunSpeedMeter | Horizontal speed (inherits global) |
| `jumpSpeed` | global.JumpSpeedMeter | Jump speed (inherits global) |
| `gameGrav` | global.GravityMeter | Gravity (inherits global) |
| `damage_taken` | false | Was hit this frame |

**States (`EnemyState` enum):**
Disabled, Iddle, Moving, Jumping, Damaged, Shooting, Shielded, Vulnerable, Dropping, Death — only Iddle and Damaged are observed in active code. Others may be planned/unused.

**Behavior:**
- In Iddle: runs `Script_move_state_enemy_1()` for movement, `Script_enemy_health()` for damage detection.
- In Damaged: plays 5-frame damage animation, returns to Iddle.

**Audio:** `Snd_enemy_destroyed` on death.

---

## E-007 — Laser Beam (`Obj_laser_beam` / `Obj_laser_base`)

**Role:** Environmental hazard. Kills the hero and destroys clones on contact.

**Classification:** `global.damageItems[0]` (active laser) and `global.damageItems[1]` (broken laser — still damaging).

**Behavior:** Static hazard. The hero or clone entering its bounding box triggers death/destruction. No observed movement logic.

---

## E-008 — Solid Platforms

**Role:** Static collidable geometry defining level structure.

**Members of `global.Solids`:**
- `Obj_block` — Standard small block
- `Obj_big` — Large block variant
- `Obj_block_mid` — Medium block
- `Obj_block_big` — Larger variant
- `Obj_block_Lshape` — L-shaped block

**Behavior:** Fully collidable. Hero, clones, and bullets interact with them. All have `Create_0.gml` events (likely for initialization only).

**Fake variants** (`Obj_block_fake`, `Obj_block_big_fake`, `Obj_block_mid_fake`, `Obj_block_Lshape_fake`): Confirmed passthrough. The hero, clones, and bullets all pass through them without collision. They are NOT members of `global.Solids`. Their `Step_0.gml` event exists but does not define collision behavior. Use case: visual geometry that does not impede movement — allows design of illusory walls, decorative structure, or background-layer elements that look solid but are not.

**Estado:** ✅ Confirmado (T-012)

---

## E-009 — Destructible Blocks (`Obj_desctructible` / `Obj_desctructible_transpartent`)

**Role:** Blocks that can be removed by shooting them.

**Behavior:** Destroyed when hit by a bullet with `mortal = true`. Plays a destroy animation. The transparent variant may be visually different but shares the same destruction logic.

---

## E-010 — Boss (`Obj_Boss_1_Body` / `Obj_Boss_1_eye`)

**Role:** Boss enemy controlled by a multi-state machine. Body is a damage item and a vulnerability target. Behavior gated by `global.effectivness` vs. `requiredEn`.

**Classification:** `global.damageItems[2]` (`Obj_Boss_1_Body`).

**States (confirmed from `Step_0.gml`):**

| State | Behavior |
|---|---|
| `Shielded` | Invulnerable. Floats with sine-wave vertical oscillation. Moves horizontally, reversing at walls. Hero bullets have no effect. |
| `Vulnerable` | Damageable. Entered when `global.effectivness >= requiredEn`. |
| `Damaged` | Hit animation plays (5 frames), then returns to Shielded. HP decremented. |
| `Dropping` | Boss falls toward floor after HP hits 0. |
| `Death` | Death animation plays, boss is destroyed. |

**HP & phase thresholds:**
- `HP` starts at 500.
- `requiredEn` changes at HP milestones (500, 499, 250) — exact per-phase values pending code verification.
- Vulnerability window: while `global.effectivness >= requiredEn`, boss transitions to Vulnerable.

**Velocidad progresiva:** A medida que el HP disminuye, la velocidad global del boss aumenta. Cuanto menos HP, más rápido se mueve todo (desplazamiento horizontal, oscilación senoidal). Este escalado es la mecánica central de dificultad del boss — los primeros hits son más fáciles de asestar que los últimos.

**Cinemática de muerte:** Al llegar HP = 0, el boss entra en `Dropping` (cae al suelo), deja de ser `damageItem` (ya no mata al héroe por contacto), y dispara una cinemática. `global.controlersEnabled = false` durante este período. Mecanismo exacto de la cinemática pendiente de análisis.

**Related entities:**
- `Obj_receiver_boss_1` — Boss-specific receiver. Attached to the boss. Multi-phase bullet accumulator (same 4-phase logic as `Obj_receiver`). Reaching Filled state increments `global.effectivness`. Feeds the Shielded → Vulnerable transition.
- `Obj_bullet_boss` — Boss-fired projectile. `global.damageItems[3]`.
- `Obj_BigRobo_lazer` — Has only `.yy` file, no GML events (TD-005). Possibly a sprite reference or incomplete feature.
- `Obj_Boss_1_eye` — Eye sub-object. Full behavior not yet analyzed.

**Estado:** ⚠️ Parcial — boss body and receiver confirmed; eye and bullet not fully analyzed.

---

## E-011 — Receiver (`Obj_receiver` / `Obj_receiver_boss_1`)

**Role:** Multi-phase bullet accumulator. Classified as `global.FxItems[0]` — bullets are absorbed on contact. On reaching its final charge phase, it increments `global.effectivness`, enabling Effectiveness doors or boss vulnerability.

**States (confirmed from `Obj_receiver/Step_0.gml`):**

| State | Trigger | Effect |
|---|---|---|
| `Resting` | Initial state or after timeout | `nHits` accumulates but phase not yet reached |
| `Phase1` | `nHits >= nHitsphase[0]` | Visual/audio cue — receiver partially charged |
| `Phase2` | `nHits >= nHitsphase[1]` | Receiver more charged |
| `Phase3` | `nHits >= nHitsphase[2]` | Receiver almost full |
| `Filled` | `nHits >= nHitsphase[3]` | `global.effectivness += 1`. Timer (`topduration`) starts. |

**Decay mechanic:** A timer starts when `Filled` is reached. If `topduration` expires before something resets it (hero death, etc.), `global.effectivness -= 1` and the state resets to `Resting`. This forces the player to act quickly after charging the receiver.

**On hero death:** `global.effectivness -= 1`, receiver resets to `Resting`.

**Boss variant (`Obj_receiver_boss_1`):** Identical multi-phase logic. Attached to the boss body. Its Filled state drives the `global.effectivness` value that the boss checks to toggle Shielded → Vulnerable.

**Estado:** ✅ Confirmado por código (`Obj_receiver/Step_0.gml`, `Obj_receiver_boss_1/Step_0.gml`)

---

## E-011b — Power Cell (`Obj_powercell`)

**Role:** Contact-activated effectivness source. When the hero or a clone touches it, `global.effectivness` is incremented. After a fixed duration (`cellDuration`), the value is decremented and the cell resets or deactivates.

**Behavior (confirmed from `Obj_powercell/Step_0.gml`):**
- Contact detection via `instance_place(x, y, Obj_hero)` or `instance_place(x, y, Obj_clone)`.
- On contact: `global.effectivness += 1`, plays `global.TapQTA[snd_index]` (progressive sound indicating charge level).
- An alarm is set for `cellDuration` frames.
- On alarm: `global.effectivness -= 1`. Cell contribution expires.

**Interaction with Effectiveness doors:** A powercell can be used to satisfy `reqEffectivness` without needing to charge a receiver. It represents a simpler, positional puzzle mechanic vs. the receiver's shooting puzzle.

**Estado:** ✅ Confirmado por código (`Obj_powercell/Step_0.gml`)

---

## E-012 — Game Manager (`Obj_game_manager`)

**Role:** Persistent singleton that holds all global state. Initialized once at game start.

**Key globals initialized:**
- All `global.controlersEnabled`, `global.shootingEnabled`, etc. (capability flags)
- `global.Solids`, `global.damageItems`, `global.FxItems` arrays
- `global.sc_unlocked[]` — level unlock state (43 entries)
- `global.sc_rooms[]` — room references (Rm_A1 to Rm_B20, then Rm_V120_1 to Rm_V120_3)
- Per-level rating, time, clone count, key, and camera tracking variables
- All enums: `PlayerState`, `EnemyState`, `GunState`, `BigStructureState`, `ButtonType`, etc.
- Language flags: `global.esp`, `global.eng`, `global.chi`, etc.

---

## E-013 — Tutorial Manager (`Obj_tutorial_manager`)

**Role:** Controls level flow, exit animation, and pause system.

**Key Properties:**
- `Exit_anim` — triggers the level exit transition when true
- `startedLogic`, `finishedlogic` — tutorial flow state

**Events:**
- `Create_0`: Loads keys, cameras, times, clones from save files.
- `Step_0`: Runs `Script_pause_system()`, handles `nextRoomOk` and `redoRoomOk` for room transitions.

---

## E-014 — UI Manager (`Obj_UI_manager`)

**Role:** Draws the HUD and manages UI state.

**Events:** `Create_0`, `Step_0`, `Draw_64` (GUI layer draw), `Alarm_0`. Full HUD content requires further investigation.

---

## E-015 — Camera (`Obj_camera`)

**Role:** Controls viewport following the hero.

**Events:** `Create_0`, `Step_0`, `Other_4` (room start). Likely uses smooth follow or snap logic. Full behavior requires further analysis.

---

## E-016 — Power Cell (`Obj_powercell`)

**Role:** Contact-activated efectivness source. Hero or clone touch → `global.effectivness += 1` for a fixed duration, then auto-reverts. Used to gate `DoorType.Effectivness` doors or boss vulnerability windows.

**States (local enum in `Create_0` — convention violation, should be in `Obj_game_manager`):**

| State | Trigger | Behavior |
|---|---|---|
| `State.Disabled` | Initial / after timer expires | Detects contact with `Obj_hero` or `Obj_clone` |
| `State.Activated` | On contact | Waits for `alarm[0]` to expire (`alarm[0] = cellDuration`) |

**On contact (Disabled → Activated):**
1. Sprite changes to `Spr_powercell_on`
2. `alarm[0] = cellDuration` — timer starts (value not defined in `Create_0`; must be set externally in room instance or parent object)
3. `audio_play_sound(global.TapQTA[clamp(global.effectivness, 0, 7)], 1, false)` — progressive sound cue based on current charge level (clamped to 8 entries)
4. `global.effectivness += 1`
5. State → Activated

**On alarm expiry (Activated → Disabled):**
1. Sprite changes to `Spr_powercell_off`
2. `global.effectivness -= 1`
3. Floor guard: `if global.effectivness <= 0 { global.effectivness = 0 }` — **powercell has its own floor protection**
4. State → Disabled — cell is reusable after reset

**Key behaviors:**
- Can be triggered by hero OR clone — enables puzzle designs where a clone holds the cell
- Sound index clamps at 7 — max 8 simultaneous powercells can provide distinct audio feedback
- Cell is reusable — after timer expires it resets to Disabled and can be touched again
- Each cell runs its own independent timer and decrement

**Deuda técnica:**
- `cellDuration` not defined in `Create_0` — origin unclear (room instance? parent object?)
- `enum State` declared locally — violates convention (enums must live in `Obj_game_manager`)

**Estado:** ✅ Confirmado por código (`Obj_powercell/Create_0.gml`, `Obj_powercell/Step_0.gml`)

---

## E-016b — Obsolete Power-Ups (ELIMINADOS)

~~`Obj_powerup_jump`~~ y ~~`Obj_powerup_shoot`~~ eran stubs incompletos de una versión anterior. Su lógica:
- Al contacto con el héroe: frenaban al héroe (`xSpeed=0`, `ySpeed=0`), deshabilitaban `global.controlersEnabled`, reproducían un sonido, esperaban 350 frames (Alarm_0) y reproducían `Snd_UI_open`.
- **Nunca establecían** `global.jumpingEnabled = true` ni `global.shootingEnabled = true` — sin efecto gameplay real.

Eliminados en T-016: carpetas borradas del disco, referencias removidas de `SQ_HD_18.yyp`.

---

## E-016c — Skin (cosmetic entity)

**Estado:** ❌ Pendiente de implementación

**Role:** Cosmetic variant of the hero sprite. Purchased with keys and cameras via the Liberation screen. Has no effect on gameplay.

**Properties per skin:**

| Property | Type | Description |
|---|---|---|
| `skin_id` | integer | Unique index (0 = default, 1..N = unlockable) |
| `tier` | integer | 1–5. Determines price bracket. |
| `cost_keys` | integer | Key cost to purchase |
| `cost_cams` | integer | Camera cost to purchase |
| `sprite_hero` | sprite ref | Replacement for `Spr_hero_*` family of sprites |
| `unlocked` | boolean | Persisted in `skins.ini` |

**Catalog structure (to be defined by art team):**

| skin_id | Tier | Keys | Cams | Name (placeholder) |
|---|---|---|---|---|
| 0 | — | free | free | Default (always equipped, cannot be purchased) |
| 1 | 1 | 5 | 0 | Common A |
| 2 | 1 | 5 | 0 | Common B |
| 3 | 2 | 10 | 5 | Uncommon A |
| 4 | 2 | 10 | 5 | Uncommon B |
| 5 | 3 | 10 | 15 | Rare A |
| 6 | 4 | 25 | 15 | Epic A |
| 7 | 5 | 40 | 30 | Legendary A |

**Note:** Skin names, sprite references, and final catalog size are design decisions. The table above defines the minimum viable catalog (7 unlockable skins + default).

**New globals required:**
```gml
global.key_wallet       // integer — spendable keys
global.cam_wallet       // integer — spendable cameras
global.equipped_skin    // integer — active skin index
```

**New save files:**
- `wallet.ini` — `key_wallet`, `cam_wallet`
- `skins.ini` — `skin_N_unlocked` flags + `equipped_skin`

---

## E-017 — Miscellaneous Interactive Objects

| Object | Role |
|---|---|
| `Obj_bell` | Spawned by radar; possibly marks secrets or points of interest |
| ~~`Obj_future_hero`~~ | **ELIMINADO (T-013).** Remanente de una versión anterior del juego. No funcional. Carpeta y referencia en `.yyp` eliminadas. |
| `Obj_cinematic1_manager` | Controls an opening cinematic sequence |
| `Obj_splash` | Splash screen handler |
| `Obj_transition` | Level transition animation object |
| `Obj_textbox` | Displays narrative or tutorial text |
| `Obj_powercell` | See E-011b below — fully analyzed |
| `Obj_stats_keep_room` | Possibly persists per-run statistics across rooms |
| `Obj_saving_mech` | Handles save logic in specific contexts |
| `Obj_follower_eye` | An eye that follows — possibly decorative or part of boss |
| `Obj_hero_eye` | Created by `Obj_hero` — visual detail element |
| ~~`Obj_hero_cloning`~~ | **ELIMINADO (T-019).** Stub sin eventos ni referencias en scripts/rooms. No era distinto de `Obj_clone` en comportamiento; solo apuntaba a `Spr_recording`. |

---

*Entities with incomplete information have been marked. Full behavior for bosses, power-ups, fake blocks, and misc objects requires dedicated code review sessions.*
