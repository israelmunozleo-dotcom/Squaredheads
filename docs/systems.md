# Squareheads — Systems

> **Methodology:** SDD — Specs Driven Design  
> **Status:** Base document generated via reverse engineering (2026-05-11)  
> **Source:** GML scripts and object events

---

## Sistema analizado: Movement System

### Archivos revisados
- `scripts/Script_move_state/Script_move_state.gml`
- `scripts/Script_collision_checking/Script_collision_checking.gml`
- `scripts/Script_move_with_collision/Script_move_with_collision.gml`
- `scripts/Script_GetUnstuck/Script_GetUnstuck.gml`
- `scripts/Script_GetUnstuck_clones/Script_GetUnstuck_clones.gml`
- `scripts/Script_GetUnstuck_special/Script_GetUnstuck_special.gml`
- `objects/Obj_hero/Step_0.gml`

### Comportamiento actual detectado
Every frame, `Script_move_state()` is called from `Obj_hero/Step_0.gml` when in `PlayerState.Moving` and `global.controlersEnabled = true`. The function reads keyboard and gamepad input, sets `xSpeed` and `ySpeed`, applies gravity when airborne, and calls a chain of sub-scripts for clone carry, collision resolution, and unstuck logic. Movement is resolved in sub-pixel steps to prevent tunneling.

**Input mapping:**
- `A` / D-pad left / left stick < -0.6 → `xSpeed = -runSpeed`
- `D` / D-pad right / left stick > 0.6 → `xSpeed = runSpeed`
- `Space` / Face 1 on ground → `ySpeed = jumpSpeed`
- `S` / left stick down / D-pad down (airborne) → extra gravity
- `Shift` / RB while moving → dash (ySpeed=0, gravity=0 for 30 frames)

**Collision resolution order:**
1. Clone carry (pre-move x/y offset by clone speed)
2. Horizontal collision with clones
3. Vertical collision with clones
4. `Script_GetUnstuck` (pre-move against Solids)
5. `x += xSpeed`, `y += ySpeed`
6. `Script_move_with_collision(global.Solids)` (post-move solid collision)
7. `Script_GetUnstuck_special(Obj_desctructible)`
8. Unstuck from clones if overlapping while moving

### Reglas inferidas
- The hero cannot overlap any object in `global.Solids` (hard collision).
- The hero can stand on and be carried by `Obj_clone` (soft surface).
- Gravity accumulates every frame unless on solid ground or clone surface.
- The dash mechanic is implemented as a zero-gravity window, not a position teleport.

### Entidades involucradas
- `Obj_hero`, `Obj_clone`, all `global.Solids`

### Posibles riesgos
- Multiple unstuck scripts running sequentially could cause jitter if the hero is sandwiched between a clone and a solid.
- The `Script_collision_checking` function stops movement upon detecting collision but does **not** actually apply the x/y step — the commented-out lines `//x += xStep; //y += yStep` suggest this was previously active. The move is done later by `Script_move_with_collision`. This redundancy could cause edge case desync.

### Preguntas abiertas
- Is `doublejump` intended to be a real double jump or just the dash? The variable is reset to `false` on landing, matching a double jump pattern, but the current code nullifies gravity instead of re-applying jump velocity.
- What does `global.movingEnabled` do specifically? It is declared but no guard was observed in `Script_move_state`.

---

## Sistema analizado: Clone System

### Archivos revisados
- `scripts/Script_cloning/Script_cloning.gml`
- `objects/Obj_clone/Create_0.gml`
- `objects/Obj_clone/Step_0.gml`
- `objects/Obj_hero/Create_0.gml` (recording variables)

### Comportamiento actual detectado
The cloning system operates in two phases: **recording** (on the hero) and **playback** (on the clone). During recording, the hero's `[x, y, xSpeed]` is pushed to a `ds_list` every frame. When recording ends, a new `Obj_clone` is created at the last recorded position, receiving a copy of the full data list. The clone then plays the list forward, hits the end, reverses to the beginning, and repeats in a ping-pong loop.

The clone uses direct position assignment — not physics simulation. Its `xSpeed`/`ySpeed` are computed as frame deltas purely for interaction purposes (carrying the hero, collision with Solids).

The clone also executes `Script_shooting_clone()` every step, making it a permanent, autonomous shooter as long as the player holds the fire button.

### Reglas inferidas
- Recording and playback are mutually exclusive states.
- A clone is always created at the hero's last position before release — not at the start of the recording.
- The clone immediately starts at the end of the recorded sequence and plays backward — so on first loop, the clone appears to "rewind" to where recording began.
- The clone counter (`global.current_clones`) is the only tracking mechanism. It is incremented/decremented but no max-clone spawn guard was found in the spawn logic.
- Clones DO participate in the rating system via `global.current_clones == global.max_clones_AX`.

### Entidades involucradas
- `Obj_hero`, `Obj_clone`

### Posibles riesgos
- If `ds_list_clear` is called but a clone reference remains active, stale data could be copied incorrectly.
- No verified maximum clone limit enforcement at spawn time — a player may be able to create more clones than the per-level `max_clones_AX` value intended.
- If the hero records a very short sequence (1-2 frames), the ping-pong reversal may create a clone that barely moves, potentially blocking passages.

### Preguntas abiertas
- Can the hero create a new clone while a previous one still exists? The code does not explicitly destroy the previous clone when a new recording starts.
- Is there a per-level clone limit enforced at the system level, or is `max_clones_AX` purely a rating metric?
- What is the `effectivness` variable on `Obj_clone`? It is initialized to 0 but never modified in observed scripts — may be a planned feature.

---

## Sistema analizado: Shooting System

### Archivos revisados
- `scripts/Script_shooting/Script_shooting.gml`
- `scripts/Script_shooting_clone/Script_shooting_clone.gml`
- `scripts/Script_destroyed_by_bullet_hero/Script_destroyed_by_bullet_hero.gml`
- `scripts/Script_destroyed_by_bullet/Script_destroyed_by_bullet.gml`
- `objects/Obj_bullet/Create_0.gml`
- `objects/Obj_bullet/Step_0.gml`

### Comportamiento actual detectado
Shooting is handled by two separate scripts — one for the hero, one for clones — both called every step from their respective objects. Both read the same input (RMB / RB) and aim at the same target (mouse or right stick). The critical difference is the `damagetohero` flag on spawned bullets.

Hero bullets: `damagetohero = false` — safe for the hero.
Clone bullets: `damagetohero = true` — lethal to the hero.

The clone has a self-protection guard: it will not fire if its position overlaps the hero (`instance_place(x,y,Obj_hero)`). This prevents instant death when the clone spawns at the hero's last position.

The `mortal` flag on bullets controls destructible block damage. It starts false and becomes true after 4 frames (Alarm 1). This means very close-range shots may not destroy blocks.

The `Obj_receiver` object (`global.FxItems[0]`) absorbs bullets — they are destroyed on contact without any secondary effect observed.

### Reglas inferidas
- Both hero and clones fire simultaneously when the fire button is held.
- The player must manage clone positions carefully to avoid being caught in clone fire.
- Bullets are not affected by gravity — they travel in a straight line indefinitely until hitting a surface or going out of bounds.
- Bullet speed is 3 px/frame. At typical level sizes, bullets reach the far wall in ~100-200 frames.
- The `GunState` enum suggests multiple bullet power states were planned (State1-5), but only State1 and State2 appear to be implemented with different alarm timers (120 vs 180 frames for lifetime).

### Entidades involucradas
- `Obj_hero`, `Obj_clone`, `Obj_bullet`, `global.Solids`, `global.FxItems`, `global.damageItems`

### Posibles riesgos
- If two clones exist simultaneously, both fire on every shooting input — the player is exposed to double the bullet density.
- The `instance_place(x,y,Obj_hero)` guard checks a single point; if the clone and hero barely overlap but are not at the exact same position, the guard may not fire.

### Preguntas abiertas
- What is the `Obj_receiver_boss_1` — does it trigger a boss phase when hit?
- Are there plans for bullet power upgrades using the full `GunState` enum?
- What are Alarm_2 (30 frames) and Alarm_0 (120 frames) on `Obj_bullet` for? They are set but their event files are present — need reading.

---

## Sistema analizado: Death System

### Archivos revisados
- `scripts/Script_move_state/Script_move_state.gml` (death trigger)
- `scripts/Script_destroyed_by_bullet_hero/Script_destroyed_by_bullet_hero.gml`
- `scripts/Script_cloning/Script_cloning.gml` (recording stop)
- `objects/Obj_hero/Step_0.gml` (Death state handler)
- `objects/Obj_keys/Step_0.gml` (key reset)

### Comportamiento actual detectado
Death is an in-level reset — it does not restart the room. The hero enters `PlayerState.Death` via three triggers. In the Death state, the hero plays its death animation. Once the animation passes frame 13, `x = initialX`, `y = initialY`, `global.controlersEnabled = true`, and the state returns to `Moving`. All clones receive `destroyclones = true` simultaneously. Keys reset to their initial positions.

### Reglas inferidas
- There is no "lives" system — the player can die and reset indefinitely.
- Death resets hero position but does NOT reset: room state, clone positions (though clones are destroyed), key positions (keys reset), or collected cameras.
- The death animation is `Spr_hero_cloning_damage`, the same sprite used for clone destruction — they share visual language.
- `audio_play_sound(Snd_hero_death, 1, false)` is called on death. Playing audio before setting `controlersEnabled = false` means there's no sound interruption issue.

### Entidades involucradas
- `Obj_hero`, `Obj_clone`, `Obj_keys`

### Posibles riesgos
- Death trigger from `damageItems` uses `place_meeting` with an array — GameMaker behavior with array arguments in `place_meeting` should be validated to ensure all members are checked.

---

## Sistema analizado: Door / Level Exit System

### Archivos revisados
- `objects/Obj_door/Create_0.gml`
- `objects/Obj_door/Step_0.gml`
- `objects/Obj_tutorial_manager/Step_0.gml`
- `scripts/Script_save_progress/Script_save_progress.gml`

### Comportamiento actual detectado
The door manages its own state machine with two door types. Proximity doors monitor distance to the hero each frame. Effectiveness doors monitor `global.effectivness`. Both require the `W` / Gamepad Y press to confirm exit. Exit triggers `Exit_anim = true` on the tutorial manager, which then handles the room transition via `global.nextRoomOk` and calls `room_goto(selectedRoom)`.

### Reglas inferidas
- The door is the only exit mechanism observed. There is no "auto-exit" or time-limit exit.
- `global.effectivness` is incremented somewhere (not yet confirmed which object does this) and reset to 0 on exit through an Effectiveness door.
- Progress is saved during exit, not after — if the game crashes during transition, progress may not save.

### Preguntas abiertas
- Which object increments `global.effectivness`? No script was found that modifies it. `Obj_clone.effectivness` exists but no assignment logic was observed.
- What is `selectedRoom` in the tutorial manager? It should reference the next room in the sequence.

---

## Sistema analizado: Rating / Save System

### Archivos revisados
- `scripts/Script_save_progress/Script_save_progress.gml`
- `scripts/Script_save_ratings/Script_save_ratings.gml`
- `scripts/Script_load_keys/Script_load_keys.gml` (referenced but not read)
- `scripts/Script_load_cams/Script_load_cams.gml` (referenced but not read)
- `objects/Obj_game_manager/Create_0.gml`

### Comportamiento actual detectado
On level exit, `Script_save_progress()` is called. It writes to 5 INI files sequentially. Each file handles a different data domain. Rating points are awarded and locked per criterion within `Script_save_ratings()`. Once a criterion is locked, it cannot increase the rating again.

Save format: INI files (plain text, local to the device). Sections are `"levels_1"`, `"keys"`, `"cams"`, `"times"`, `"clones"`, `"ratings"`.

### Reglas inferidas
- Progress is per-playthrough (INI-based), not cloud-synced.
- The rating system is additive and non-destructive: once awarded, points cannot be taken away.
- Best times are maintained: only lower times override stored values.

### Posibles riesgos
- INI files can be manually edited by players, bypassing the progression lock.
- `show_message(string("saved"))` is still present in A1's time-save block — this is a debug call that will show a dialog mid-game.

---

## Sistema analizado: Quantum Shift System

### Archivos revisados
- `objects/Obj_hero/KeyPress_49.gml`
- `objects/Obj_hero/Step_0.gml` (Quantum state cases)

### Comportamiento actual detectado
Pressing `1` triggers a state transition from `Moving` to `StartQuantum`. A `roomFade` value ramps to 1.0 (black screen). At full black, `Alarm[1]` is set to 15 frames. After 15 frames, `roomFade` ramps back to 0. When fully transparent again, new physics values are randomly generated and the state returns to `Moving`.

### Reglas inferidas
- Physics values are applied globally to `global.GravityMeter`, `global.JumpSpeedMeter`, `global.RunSpeedMeter`.
- Clones spawned after the shift use the new values for their xSpeed/ySpeed interaction calculations (delta-based).
- Clones spawned before the shift are not affected in their position replay (direct assignment).
- Enemy physics are also affected since enemies read from the same global values.

### Preguntas abiertas
- Is this mechanic intentional for normal gameplay, or a prototype/debug feature? No level design evidence of it being required to pass a level was found.
- `global.shiftingEnabled` exists but is not guarded in the KeyPress event — needs to be added if this feature should be lockable.

---

## Sistema analizado: Input System (Multi-device)

### Archivos revisados
- `scripts/Script_move_state/Script_move_state.gml`
- `scripts/Script_shooting/Script_shooting.gml`
- `scripts/Script_cloning/Script_cloning.gml`

### Comportamiento actual detectado
The game simultaneously reads keyboard+mouse and gamepad (device 0) every frame. Both are valid at all times — no mode switching is required. Gamepad uses a `deadzone = 0.25` for the left stick.

**Full input map:**
| Action | Keyboard / Mouse | Gamepad | GML Constant |
|---|---|---|---|
| Move left | `A` | D-pad left / Left stick left | `gp_padl` / `gp_axislh` |
| Move right | `D` | D-pad right / Left stick right | `gp_padr` / `gp_axislh` |
| Move down (fast-fall) | `S` | D-pad down / Left stick down | `gp_padd` / `gp_axislv` |
| Jump | `Space` | Face 1 (A / Cross) | `gp_face1` |
| Dash | `Shift` | **Right Bumper (RB)** | `gp_shoulderr` |
| Start clone recording | Left Mouse Button | **Left Trigger (LT)** | `gp_shoulderlb` |
| Attach to clone | `E` | **Left Bumper (LB)** | `gp_shoulderl` |
| Shoot | Right Mouse Button | **Right Trigger (RT)** | `gp_shoulderrb` |
| Interact (door) | `W` | Face 4 (Y / Triangle) | `gp_face4` |
| Quantum shift | `1` | — | — |
| Radar | `2` | — | — |
| Game restart (debug) | `0` | — | — |

### Posibles riesgos
- No gamepad button conflicts detected. All 4 shoulder/trigger buttons map to distinct actions: LB (attach), LT (record), RB (dash), RT (shoot).
- The `E` key (keyboard attach) and LMB (keyboard record) are clearly separate on keyboard+mouse as well — no conflict there either.

---

---

## Sistema analizado: Effectivness System

### Archivos revisados
- `objects/Obj_receiver/Step_0.gml`
- `objects/Obj_powercell/Step_0.gml`
- `objects/Obj_receiver_boss_1/Step_0.gml`
- `objects/Obj_Boss_1_Body/Step_0.gml`
- `objects/Obj_door/Step_0.gml` (consumer — reads the value)
- `objects/Obj_game_manager/Create_0.gml` (declaration: `global.effectivness = 0`)

### Comportamiento actual detectado

`global.effectivness` is a shared integer counter that gates two systems: Effectiveness doors and boss vulnerability. It has three independent sources of increment, all confirmed in code.

**Source 1 — `Obj_receiver` (multi-phase bullet accumulator):**
The receiver tracks bullet hits in `nHits`. It advances through 4 charge phases (Phase1 → Phase2 → Phase3 → Filled) based on thresholds in `nHitsphase[]`. On reaching Filled: `global.effectivness += 1` and a `topduration` timer starts. When the timer expires: `global.effectivness -= 1` and the receiver resets to Resting. On hero death: receiver decrements and resets immediately.

**Source 2 — `Obj_powercell` (contact activator):**
When the hero OR a clone overlaps a powercell: `global.effectivness += 1` immediately. A progressive sound (`global.TapQTA[snd_index]`) plays. After `cellDuration` frames (alarm): `global.effectivness -= 1`. Each powercell runs its own alarm independently.

**Source 3 — `Obj_receiver_boss_1` (boss receiver):**
Identical to `Obj_receiver` in logic. Attached to the boss body. Its Filled state feeds `global.effectivness`, which the boss reads to determine Shielded vs. Vulnerable state.

**Consumer 1 — `Obj_door` (Effectiveness door):**
Reads `global.effectivness >= reqEffectivness` every step to toggle open/closed. Resets `global.effectivness = 0` on successful exit.

**Consumer 2 — `Obj_Boss_1_Body`:**
Reads `global.effectivness >= requiredEn` every step. When true → Vulnerable (damageable). `requiredEn` increases at HP milestones (500, 499, 250), making the boss progressively harder to stun.

### Reglas inferidas
- `global.effectivness` can exceed 1 if multiple sources are simultaneously Filled.
- All increments are temporary — every source also has a paired decrement (timeout or hero death).
- Doors and boss vulnerability are live — they respond in real time to fluctuations in the counter.
- `global.effectivness` resets to 0 on Effectivness door exit only — not on Proximity door exit.
- Clones can trigger powercells, enabling designs where a clone holds a cell while the hero acts elsewhere.
- Boss vulnerability can be lost mid-fight if the receiver timer expires before the player lands a hit — time pressure is intentional.

### Entidades involucradas
- `Obj_receiver` — primary puzzle mechanic (bullet-charging)
- `Obj_receiver_boss_1` — boss variant
- `Obj_powercell` — contact activator
- `Obj_door` — consumer (Effectiveness type)
- `Obj_Boss_1_Body` — consumer (vulnerability gate)
- `Obj_clone` — can trigger powercells

### Posibles riesgos
- **Negative counter:** No floor guard (`max(0, ...)`) was observed in any decrement path. If a race condition causes a decrement on an already-zero counter, `global.effectivness` goes negative, permanently locking Effectiveness doors. Needs validation.
- **Double-decrement on exit:** If a receiver is in Filled state when the hero exits through an Effectiveness door, the door resets `effectivness = 0` AND the receiver timer will later fire `effectivness -= 1`, potentially producing -1.
- **Multiple receivers per level:** Two receivers filling simultaneously can push `effectivness` to 2+, which works for `reqEffectivness = 1` doors but may complicate boss `requiredEn` comparisons.
- **Boss and door in same level:** Placing a receiver_boss_1 and a regular Effectiveness door in the same level would share the counter — unintended interference possible.

### Preguntas abiertas
- Can `global.effectivness` go negative? No floor guard confirmed.
- What happens if a receiver is hit again after reaching Filled (before timer expires)? Does `nHits` cap or continue accumulating?
- Exact `nHitsphase[]` values not extracted — how many bullets per phase?
- Exact `cellDuration` value not extracted — how long does a powercell contribution last?
- Which specific A-series and B-series levels use `DoorType.Effectivness` vs. `DoorType.Proximity`?

### Recomendación
- Add `global.effectivness = max(0, global.effectivness - 1)` in all decrement paths to prevent negative values — document as T-029.
- Extract `nHitsphase[]` from `Obj_receiver/Create_0.gml` for level design documentation.
- Extract `cellDuration` from `Obj_powercell/Create_0.gml`.
- Map all 40 rooms to door type to understand which levels use this system.

---

---

## Sistema analizado: Boss System

### Archivos revisados
- `objects/Obj_Boss_1_Body/Step_0.gml` (confirmado en T-010 — estados, HP, requiredEn)
- `objects/Obj_receiver_boss_1/Step_0.gml` (confirmado en T-010 — acumulador multi-fase)
- Información complementaria provista por el equipo de diseño (T-014)

### Comportamiento actual detectado

El boss tiene un sistema de dificultad progresiva basado en HP: **a menor HP, mayor velocidad global**. Usa dos receivers (`Obj_receiver_boss_1`) como "switches" de escudo. El héroe debe cargar ambos disparando para quitar el escudo y poder dañar al boss. Los switches tienen un timer — si no se aprovecha la ventana de vulnerabilidad, el escudo se reactiva.

**Ciclo de combate:**

1. **Shielded (escudo activo):** Boss invulnerable. Se mueve con oscilación senoidal vertical + desplazamiento horizontal. Los dos receivers aceptan balas del héroe.
2. **Charging:** El héroe dispara a los dos `Obj_receiver_boss_1`. Cada receiver avanza por sus fases (Phase1 → Phase2 → Phase3 → Filled) al acumular hits. Cuando ambos receivers alcanzan Filled, `global.effectivness` llega a 2 (o el valor requerido).
3. **Vulnerable:** `global.effectivness >= requiredEn` → boss entra en estado Vulnerable. Ahora puede ser dañado por balas del héroe.
4. **Damaged:** Una bala impacta al boss → `HP -= 1` → animación de daño → regresa a Shielded. Los receivers se resetean.
5. **Timer de los switches:** Si el héroe no daña al boss durante la ventana de vulnerabilidad, los receivers expiran (`topduration`), `global.effectivness` baja por debajo de `requiredEn`, y el boss regresa a Shielded automáticamente.
6. **Escalada de velocidad:** `requiredEn` cambia con el HP del boss (umbrales: 500, 499, 250), y la velocidad del boss aumenta progresivamente — cuanto menos HP tiene, más rápido se mueve todo.
7. **Muerte (HP = 0):** Boss entra en estado `Dropping` → cae al suelo. **En este estado, el body ya NO está en `global.damageItems`** — el héroe puede acercarse sin morir. Se dispara una cinemática de muerte.

**Cinemática de muerte:** Implementada al llegar a HP = 0. El `Obj_Boss_1_Body` activa una secuencia cinemática (controlada internamente o vía `Obj_cinematic1_manager` — mecanismo exacto pendiente de confirmar). Durante la caída y explosión, `global.controlersEnabled = false` para que el jugador no pueda moverse.

### Reglas inferidas
- El boss es invulnerable en todo momento excepto durante la ventana de estado Vulnerable.
- La ventana de vulnerabilidad se abre SOLO cuando `global.effectivness >= requiredEn` (ambos receivers en Filled).
- La ventana es temporal — los receivers tienen un timer de decaimiento. Si el héroe no actúa a tiempo, el boss re-escuda.
- La velocidad global del boss (desplazamiento horizontal, oscilación) escala inversamente con HP — más daño = más rápido.
- `requiredEn` aumenta con las fases de HP, exigiendo recargar los receivers más veces o más rápido en las fases finales.
- Al morir (HP = 0), el boss deja de ser un `damageItem` — el héroe es seguro durante la cinemática de muerte.
- La muerte dispara una cinemática antes de que el nivel termine.

### Entidades involucradas
- `Obj_Boss_1_Body` — Cuerpo principal, estado del boss, HP, velocidad
- `Obj_receiver_boss_1` (×2) — Los dos "switches" de escudo; acumuladores de balas del héroe
- `Obj_Boss_1_eye` — Sub-objeto visual; comportamiento completo no analizado aún
- `Obj_bullet_boss` — Proyectil del boss; `global.damageItems[3]`; comportamiento de disparo no analizado
- `Obj_BigRobo_lazer` — Sin eventos GML; posible sprite o feature incompleto (TD-005)

### Posibles riesgos
- Si `global.effectivness` puede volverse negativo (ver T-029), el boss podría quedar permanentemente en Vulnerable si el counter baja a -1 y luego nunca sube a `requiredEn`. O alternativamente, si baja demasiado, el boss podría nunca ser vulnerable.
- Si la cinemática de muerte no desactiva `global.controlersEnabled`, el héroe puede salir del nivel antes de que termine la animación.
- Con dos receivers activos simultáneamente, `global.effectivness` puede llegar a 2 al mismo tiempo. Si `requiredEn = 1`, el boss puede quedar vulnerable con un solo receiver — confirmar si esto es intencional.
- La escalada de velocidad afecta las mismas variables globales que el Quantum Shift (`global.GravityMeter`, etc.) — confirmar si la velocidad del boss se implementa en sus propias variables o comparte las globales del héroe.

### Preguntas abiertas
- ¿Cuántos hits recibe el boss por nivel de HP? ¿Cuántos impactos de bala equivalen a un punto de daño?
- ¿`Obj_Boss_1_eye` dispara al héroe o es puramente visual?
- ¿La cinemática de muerte usa `Obj_cinematic1_manager` o tiene lógica propia en el `Obj_Boss_1_Body`?
- ¿La escalada de velocidad modifica variables locales del boss o `global.RunSpeedMeter` (lo que afectaría también al héroe y clones)?
- ¿Cuál es el valor exacto de `requiredEn` en cada fase (500 HP, 499 HP, 250 HP)?

### Recomendación
- Leer `Obj_Boss_1_eye/Step_0.gml` para confirmar si dispara (T-014 pendiente parcial).
- Leer `Obj_bullet_boss/Create_0.gml` y `Step_0.gml` para entender el patrón de disparo del boss.
- Confirmar que la cinemática desactiva correctamente los controles.
- Confirmar que el floor guard de `global.effectivness` (T-029) es compatible con el sistema del boss.

---

---

## Sistema analizado: Pause System

### Archivos revisados
- `scripts/Script_pause_system/Script_pause_system.gml`
- `objects/Obj_pause_button/Create_0.gml`
- `objects/Obj_pause_button/Step_0.gml`

### Comportamiento actual detectado

El sistema de pausa es un toggle global activado con `Escape` / gamepad Start. Al pausar, congela todas las instancias del room excepto `Obj_tutorial_manager` (que es quien llama al script cada frame y permanece activo para procesar el menú). Se crean 4 instancias de `Obj_pause_button` en el centro de la cámara.

**Trigger de pausa:**
```gml
if ((keyboard_check_pressed(vk_escape) || gamepad_button_check_pressed(0, gp_start))
    && global.controlersEnabled)
```
Solo funciona cuando `global.controlersEnabled = true`. No se puede pausar durante: muerte del héroe, cinemáticas, animación de attach al clon, ni transición de nivel.

**Al pausar (`global.paused = true`):**
1. `instance_deactivate_all(true)` — desactiva todo excepto el tutorial manager
2. Se crean 4 `Obj_pause_button` en posición relativa a la cámara activa
3. `global.draw_pause = true` — la UI dibuja el overlay de pausa

**Botones del menú de pausa:**

| Posición | Tipo (`ButtonTypePause`) | Acción | Estado |
|---|---|---|---|
| 1 | `Continue` | Reanuda el juego. `instance_activate_all()` + `global.paused = false` | ✅ Funcional |
| 2 | `Retry` | Reinicia la sala. `room_restart()` + `global.effectivness = 0` | ✅ Funcional |
| 3 | `Liberation` | Sin acción implementada para confirmar (gp_face1 no procesado en este case) | ❌ No funcional |
| 4 | `BackToMenu` | `audio_stop_all()` + `global.effectivness = 0` + `room_goto(Rm_Select_stage_1)` | ✅ Funcional |

**Navegación (gamepad):**
- D-pad arriba/abajo o stick izquierdo vertical (umbral ±0.9) para moverse entre botones
- `global.canChoose` actúa como debounce — se pone `false` en cada navegación y un `alarm[0]` de 15 frames lo reactiva (`Snd_flip` suena en cada movimiento)
- `global.but1p` / `but2p` / `but3p` / `but4p` — flags de focus; solo uno activo a la vez

**Navegación (teclado + ratón):**
- El `Step_0` solo cambia `image_index` según `selected` en modo KeysAndMouse
- No hay lógica de teclado para navegar entre opciones — solo detección de `selected` (probablemente via evento de mouse en `Obj_pause_button` no analizado)

**Al reanudar (`global.paused = false`):**
1. `instance_activate_all()` — reactiva todo (incluidos botones dormidos de pausas previas)
2. `instance_deactivate_object(Obj_pause_button)` — desactiva todos los botones inmediatamente

### Reglas inferidas
- La pausa congela el juego completamente. Nada se mueve, dispara ni graba durante la pausa.
- `Obj_tutorial_manager` es la única entidad activa durante la pausa — gestiona el menú y procesa input.
- `Continue` es el único botón seleccionado por defecto (focus en posición 1).
- `Retry` hace un reinicio completo de sala (`room_restart()`), que es distinto del reinicio por muerte (que es posicional, sin reiniciar la sala).
- `Retry` y `BackToMenu` ambos resetean `global.effectivness = 0` al salir.
- No se puede pausar en medio de muerte, cinemática, ni mientras el héroe está adherido a un clon.

### Entidades involucradas
- `Obj_tutorial_manager` — llama a `Script_pause_system()` cada frame desde su `Step_0`; permanece activo durante la pausa
- `Obj_pause_button` — menú de pausa; 4 instancias creadas en cada ciclo de pausa
- `Obj_UI_manager` — lee `global.draw_pause` para dibujar el overlay de pausa (inferido, no confirmado)

### Posibles riesgos
- **Acumulación de instancias:** Los `Obj_pause_button` nunca se destruyen — solo se desactivan. Cada ciclo de pausa crea 4 nuevos botones. En sesiones largas, el pool de instancias dormidas crece indefinidamente. Riesgo de degradación de rendimiento en sesiones prolongadas.
- **Botón Liberation sin acción:** El jugador puede navegar hasta "Liberation" pero confirmar (gp_face1) no hace nada. Si este botón tiene una función de diseño prevista, está sin implementar — deuda de producto.
- **Frame de activación:** Al reanudar, `instance_activate_all()` ejecuta antes de `instance_deactivate_object(Obj_pause_button)`. Existe un frame donde todos los botones acumulados están activos simultáneamente — posible flicker visual o conflicto de input.
- **No pauseable durante controlsDisabled:** El jugador no puede pausar mientras el héroe muere. Si la animación de muerte es larga, el jugador queda atrapado sin poder salir a menú.

### Preguntas abiertas
- ¿Qué hace `ButtonTypePause.Liberation`? ¿Era un "liberar al clon" (reset clones sin reiniciar nivel)? ¿Un checkpoint? ¿Feature abandonada?
- ¿`Obj_pause_button` tiene eventos de mouse (`Mouse_4`, `GlobalLeft_Pressed`, etc.) para navegación con ratón?
- ¿`global.draw_pause` es leído por `Obj_UI_manager` o por `Obj_tutorial_manager` para dibujar el overlay?
- ¿`global.but1p` está declarado en `Obj_game_manager/Create_0.gml`? No aparece en la lista de globals conocidos.

### Recomendación
- **Destruir botones en lugar de desactivarlos.** Cambiar el flujo de unpause para llamar `with (Obj_pause_button) instance_destroy()` en lugar de `instance_deactivate_object(Obj_pause_button)`. Registrar como tarea de deuda técnica (T-030).
- **Definir o eliminar Liberation.** Si no hay plan para esta acción, remover el botón del menú. Si sí hay plan, especificarlo e implementarlo (T-031).
- **Verificar que `global.but1p` – `but4p` estén declarados en `Obj_game_manager`.** Si no lo están, la pausa puede fallar en ciertos order-of-events.

---

## Sistema analizado: Basic Enemy (`Obj_enemy`)

### Archivos revisados
- `scripts/Script_move_state_enemy_1/Script_move_state_enemy_1.gml`
- `objects/Obj_enemy/Create_0.gml`
- `objects/Obj_enemy/Step_0.gml`
- `objects/Obj_enemy/Alarm_0.gml`
- `objects/Obj_enemy/Destroy_0.gml`
- `objects/Obj_enemy/Keyboard_48.gml`
- `scripts/Script_enemy_health/Script_enemy_health.gml`
- `objects/Obj_enemy_generator/Other_4.gml`
- `rooms/Rm_A*.yy`, `rooms/Rm_B*.yy`

### Estado de integración

`Script_move_state_enemy_1()` sí está vinculado al objeto enemigo: `Obj_enemy/Step_0.gml` lo llama cada frame mientras `myState == EnemyState.Iddle`.

Sin embargo, no se encontraron instancias directas de `Obj_enemy` colocadas en rooms. El camino de aparición previsto es `Obj_enemy_generator`, que crea 80 enemigos aleatorios en su User Event 4 (`Other_4.gml`). Las 40 instancias de `Obj_enemy_generator` encontradas en rooms A/B están marcadas con `ignore:true`, por lo que no están activas desde los archivos de sala actuales. En el estado actual del proyecto, el sistema parece implementado y registrado en el `.yyp`, pero no vinculado a gameplay activo salvo que algún código externo dispare explícitamente el User Event 4 del generador o se quite el `ignore` en rooms.

### Movimiento

El enemigo usa un movimiento horizontal simple:
- Si `alarm[0] < 0`, elige una dirección aleatoria izquierda/derecha (`choose(-1, 1)`) y asigna `xSpeed = direction * runSpeed`.
- Después reinicia `alarm[0] = 60`, por lo que intenta cambiar dirección aproximadamente cada segundo.
- Si va a chocar horizontalmente contra `Obj_block`, `Obj_big` u `Obj_desctructible`, invierte `xSpeed`.
- Finalmente aplica `x += xSpeed`.

El script calcula `Ontheground` contra `Obj_block`, `Obj_clone`, `Obj_big` y `Obj_desctructible`, pero esa variable no se usa después. No hay gravedad aplicada, salto, caída, ni ajuste vertical en este script.

### Detección del héroe y ataque

No hay detección de `Obj_hero` en `Script_move_state_enemy_1()` ni en `Obj_enemy/Step_0.gml`. Tampoco hay lógica de disparo, persecución, daño por contacto al héroe, línea de visión, rango de aggro ni uso real de `EnemyGunState` para este enemigo básico.

### Daño y muerte

`Obj_enemy` llama `Script_enemy_health(Snd_enemy_destroyed)` mientras está en `EnemyState.Iddle`.

La salud funciona así:
- Si el enemigo se superpone con `Obj_bullet`, busca una bala en `(x, y - 1)`.
- Si encuentra la bala, marca `damage_taken = true`, resta `myHealth -= 1`, cambia a `Spr_Boss_1_unlocked_damage`, pasa a `EnemyState.Damaged` y destruye la bala.
- Si `myHealth <= 0`, reproduce el sonido recibido como argumento y cambia a `EnemyState.Death`.

Hay una brecha importante: `Obj_enemy/Step_0.gml` no tiene case para `EnemyState.Death`, así que la muerte no destruye la instancia ni reproduce una animación final visible desde este flujo. `Alarm_0.gml` sí destruye la instancia, pero no se encontró una asignación de `alarm[0]` durante la muerte. Además, `Obj_enemy/Destroy_0.gml` asigna `myState = EnemyState.Iddle`, lo cual no tiene efecto útil porque la instancia ya se está destruyendo.

### Generador

`Obj_enemy_generator/Other_4.gml` intenta crear 80 `Obj_enemy` en posiciones aleatorias dentro del room:
- Mantiene un margen de 350 px desde los bordes.
- Evita colocar enemigos a menos de 35 px entre sí.
- Evita `Obj_big`.
- Guarda posiciones temporalmente en `global.enemy_positions` y destruye la lista al final.

Aunque el comentario dice "120px spacing", la distancia real usada es 35 px.

### Reglas inferidas
- El enemigo básico es patrulla aleatoria horizontal, no shooter.
- No detecta ni persigue al héroe.
- Solo recibe daño de `Obj_bullet`.
- La muerte queda incompleta o desconectada: cambia el estado a `Death`, pero no hay case de Step que destruya la instancia.
- El sistema no parece activo en niveles por configuración de rooms: los generadores están presentes pero ignorados.

### Riesgos / deuda técnica
- `Obj_enemy_generator` está colocado en muchas rooms pero con `ignore:true`; esto puede confundir porque parece integrado en mapas, pero no corre.
- `EnemyState.Death` no tiene comportamiento en `Obj_enemy/Step_0.gml`.
- `Ontheground`, `jumpSpeed`, `gameGrav` y `EnemyGunState` sugieren comportamiento planeado pero no implementado.
- `Obj_enemy_generator` usa `global.enemy_positions` como lista temporal; está bien destruida al final, pero usar una global para trabajo local aumenta el riesgo si el evento falla antes de limpiar.
- El daño usa `Spr_Boss_1_unlocked_damage` en un enemigo básico, probablemente sprite placeholder o referencia equivocada.

---

## Sistema actualizado: Level Progression v1.20

### Archivos revisados / modificados
- `objects/Obj_game_manager/Create_0.gml`
- `objects/Obj_saving_mech/Other_4.gml`
- `objects/Obj_scenario_button/Step_0.gml`
- `objects/Obj_tutorial_manager/Draw_0.gml`
- `rooms/Rm_B20/Rm_B20.yy`
- `rooms/Rm_V120_1/Rm_V120_1.yy`
- `rooms/Rm_V120_2/Rm_V120_2.yy`
- `rooms/Rm_V120_3/Rm_V120_3.yy`

### Estado actual

La progresión de escenarios ahora contiene 43 entradas:

- `Rm_A1` a `Rm_A20`
- `Rm_B1` a `Rm_B20`
- `Rm_V120_1` a `Rm_V120_3`

`global.sc_count` fue ampliado a 43 tanto en `Obj_game_manager/Create_0.gml` como en `Obj_saving_mech/Other_4.gml`. `global.sc_rooms[]` conserva todos los niveles existentes y agrega los tres niveles v1.20 al final.

### Flujo de salida

`Rm_B20` conserva su boss y su flujo existente: al derrotar al boss, el boss cae, se destruye y deja disponible la puerta. La puerta no cambia automáticamente de room al matar al boss; el jugador debe entrar en ella. Esa puerta ahora apunta a `Rm_V120_1`.

Los nuevos niveles se encadenan así:

`Rm_B20 -> Rm_V120_1 -> Rm_V120_2 -> Rm_V120_3`

`Rm_V120_3` regresa a `Rm_Select_stage_1`.

### Unlocks y panel de resultados

`Obj_tutorial_manager/Draw_0.gml` ahora reconoce índices de desbloqueo para:

- `Rm_B18` = 37
- `Rm_B19` = 38
- `Rm_B20` = 39
- `Rm_V120_1` = 40
- `Rm_V120_2` = 41
- `Rm_V120_3` = 42

El panel de resultados tenía datos de rating/tiempo/clones solo para `Rm_A1` a `Rm_A20`. Para evitar crashes en niveles B/v1.20, ahora inicializa valores por defecto (`rating = 0`, tiempos y clones en 0) antes del switch, y los niveles v1.20 declaran sus rangos de llaves/cámaras.

### Riesgos / deuda técnica

- El selector visible de `Rm_Select_stage_1` sigue teniendo 20 botones de escenario. Aunque el arreglo de progreso ya tiene 43 entradas, falta una solución UX clara para seleccionar B/v1.20 directamente desde menú.
- Los niveles v1.20 usan fallback de rating porque el sistema de rating persistente sigue modelado alrededor de `Rm_A1` a `Rm_A20`.
- Las llaves/cámaras de v1.20 reutilizan índices existentes de los arrays guardados para evitar ampliar los archivos de persistencia de collectibles en esta pasada.

---

*Systems not yet analyzed in depth: Camera system, Cinematic system, Language system, Radar system, Power-up system (jump/shoot variants).*
