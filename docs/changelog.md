# Squareheads — Changelog

> **Methodology:** SDD — Specs Driven Design  
> **Format:** Entries logged with date, type, and scope. All pre-existing changes are derived from git history and code inspection — not from active development during this session.

---

## [SDD-FR016] — 2026-05-11 — Spec: Sistema de Skins (Liberation)

**Type:** Design
**Scope:** Skin system, wallet system, Liberation button, save system
**Author:** Claude (sesión SDD — decisión de producto por Mike)

Decisión de producto recibida: el botón **Liberation** del menú de pausa abrirá una tienda de skins cosméticas para el héroe. Las skins se compran con llaves y cámaras acumuladas a lo largo de los niveles.

**Spec creada: FR-016** en `requirements.md`. Cubre: wallet system (llaves y cámaras como divisas separadas), pantalla de Liberation, lógica de compra, persistencia, y reglas de precio por tier.

**Lógica de precios definida (R-019):**
- Tier 1 — Common: 5 🔑
- Tier 2 — Uncommon: 10 🔑 + 5 📷
- Tier 3 — Rare: 10 🔑 + 15 📷
- Tier 4 — Epic: 25 🔑 + 15 📷
- Tier 5 — Legendary: 40 🔑 + 30 📷

**Decisiones de diseño clave:**
- Los wallets (`key_wallet`, `cam_wallet`) son INDEPENDIENTES del tracking de rating — comprar skins nunca afecta medallas ni progreso.
- Los créditos se acumulan solo en primera recogida de cada llave/cámara — no se puede farmear repitiendo el mismo nivel.
- Todas las skins de Tier 2+ requieren cámaras — incentiva desarrollar habilidad de disparo.
- Catálogo mínimo: 7 skins + default. Catálogo final pendiente de arte.

**Archivos modificados:**
- `docs/requirements.md` — FR-016 agregado
- `docs/game_rules.md` — R-019 (14 reglas del skin system)
- `docs/entities.md` — E-016c agregado (entidad Skin con catálogo de referencia)
- `docs/agent_handoff.md` — Liberation DQ marcado RESOLVED
- `docs/tasks.md` — T-031 redefinido; T-032, T-033, T-034 agregados

**No se modificó ningún archivo GML — todo es especificación.**

**Open items introducidos:**
- ¿La skin equipada se aplica inmediatamente al reanudar o al siguiente nivel?
- ¿La tienda también es accesible desde el menú principal?
- ¿Las skins son sprite completos o sistema de color overlay?
- Cantidad exacta de llaves y cámaras por nivel — necesaria para validar que Tier 5 es alcanzable sin farmear.

---

## [SDD-T016] — 2026-05-11 — Análisis de power-ups + eliminación de stubs

**Type:** Documentation + Refactor (eliminación de objetos obsoletos)
**Scope:** Power-up system — `Obj_powerup_jump`, `Obj_powerup_shoot`, `Obj_powercell`
**Author:** Claude (sesión SDD — T-016)

`Obj_powerup_jump` y `Obj_powerup_shoot` analizados y confirmados como stubs incompletos: detectaban contacto con el héroe, frenaban su movimiento, deshabilitaban controles por 350 frames y reproducían un sonido de UI — pero **nunca asignaban** `global.jumpingEnabled` ni `global.shootingEnabled`. Sin efecto gameplay real. Eliminados del proyecto por decisión del equipo.

`Obj_powercell` completamente documentado. Máquina de estados Disabled → Activated. En contacto (héroe o clon): `effectivness += 1`, sprite activo, timer `cellDuration`. Al expirar: `effectivness -= 1` con floor guard propio (`max 0`). Sonido progresivo `TapQTA[clamp(effectivness, 0, 7)]`. Celda reutilizable después del reset.

**Deuda técnica identificada:**
- TD-007: `enum State` declarado localmente en `Obj_powercell/Create_0` — debe moverse a `Obj_game_manager`
- TD-008: `cellDuration` usada sin definirse en `Create_0` — origen desconocido

**Specs afectadas:** E-016 (reescrito — ahora documenta Obj_powercell), E-016b (nuevo — obsoletos eliminados)

**Archivos modificados:**
- `SQ_HD_18.yyp` — Referencias a `Obj_powerup_jump` y `Obj_powerup_shoot` eliminadas
- `objects/Obj_powerup_jump/` — **Directorio eliminado**
- `objects/Obj_powerup_shoot/` — **Directorio eliminado**
- `docs/entities.md` — E-016 reescrito; E-016b agregado
- `docs/agent_handoff.md` — Power-up system actualizado; TD-007 y TD-008 agregados
- `docs/tasks.md` — T-016 marcado `[x]`

**No se modificó ningún archivo GML funcional.**

---

## [SDD-T015] — 2026-05-11 — Análisis del sistema de pausa

**Type:** Documentation
**Scope:** Pause system — `Script_pause_system`, `Obj_pause_button`
**Author:** Claude (sesión SDD — T-015)

Sistema de pausa completamente analizado. Trigger: `Escape` / gamepad Start (solo con `global.controlersEnabled = true`). Congela todo con `instance_deactivate_all(true)` excepto `Obj_tutorial_manager`.

**Botones del menú:** Continue (reanuda), Retry (`room_restart()` + reset effectivness), Liberation (sin acción implementada — no funcional), BackToMenu (`room_goto(Rm_Select_stage_1)` + reset effectivness + `audio_stop_all()`). Navegación con D-pad/stick, debounce de 15 frames via `alarm[0]`.

**Deuda técnica identificada:**
- Botones nunca destruidos, solo desactivados → acumulan instancias dormidas → T-030
- `ButtonTypePause.Liberation` navegable pero sin lógica de confirmación → T-031 (bloqueado por decisión de producto)

**Specs afectadas:** R-016 (nuevo — Pause System Rules), R-017 y R-018 renumerados desde R-016/R-017

**Archivos modificados:**
- `docs/systems.md` — Nuevo bloque: Pause System
- `docs/game_rules.md` — R-016 (Pause), R-017 (Receiver renumerado), R-018 (Powercell renumerado)
- `docs/tasks.md` — T-015 `[x]`; T-030 y T-031 creados

**No se modificó ningún archivo GML.**

---

## [SDD-T011-T014] — 2026-05-11 — Validación de incógnitas: clones, bloques falsos, future_hero, boss

**Type:** Documentation + Refactor (eliminación de objeto obsoleto)
**Scope:** Clone system, Block system, Boss system, project cleanup
**Author:** Claude (sesión SDD — T-011 a T-014, info provista por equipo)

Cuatro tareas de Phase 1 completadas con información directa del equipo de diseño:

**T-011 — Sin spawn guard en clones (OQ-002 RESOLVED):**
No existe ningún código que impida crear clones por encima de `max_clones_AX`. El contador `global.current_clones` existe únicamente para el criterio de rating (`current_clones == max_clones_AX` → +1 punto). El jugador puede crear clones ilimitados en cualquier nivel. T-025 sigue bloqueado hasta decisión de producto sobre si implementar la restricción real.

**T-012 — Bloques falsos son passthrough (DQ-005 RESOLVED):**
`Obj_block_fake`, `Obj_block_big_fake`, `Obj_block_mid_fake`, `Obj_block_Lshape_fake` son geometría visual sin colisión. Héroe, clones y balas los atraviesan. No están en `global.Solids`. R-015.4 confirmado.

**T-013 — `Obj_future_hero` eliminado (DQ-004 RESOLVED):**
Remanente de una versión anterior del juego. No funcional. Eliminado del proyecto por decisión del equipo.

**T-014 — Sistema del boss documentado:**
Mecánicas confirmadas por el equipo: velocidad global del boss escala inversamente con HP (más daño = más rápido); el héroe dispara a dos receivers para quitar el escudo y abrir la ventana de vulnerabilidad; los switches tienen timer de decaimiento (si el héroe no actúa, el escudo se reactiva); al llegar a 0 HP, el boss entra en `Dropping` (ya no mata al héroe por contacto) y dispara una cinemática de muerte.

**Specs afectadas:** OQ-002 (RESOLVED), DQ-004 (RESOLVED), DQ-005 (RESOLVED), FR-002 (actualizado), R-015.4 (confirmado)

**Archivos modificados:**
- `SQ_HD_18.yyp` — Referencia a `Obj_future_hero` eliminada
- `objects/Obj_future_hero/` — **Directorio eliminado** (Create_0, Step_0, Draw_0, Alarm_0, Alarm_1, .yy)
- `docs/agent_handoff.md` — OQ-002, DQ-004, DQ-005 marcados RESOLVED
- `docs/requirements.md` — FR-002 actualizado: límite de clones es solo criterio de rating
- `docs/game_rules.md` — R-015.4 confirmado como passthrough
- `docs/entities.md` — E-008 fake variants confirmadas; E-010 Boss actualizado con velocidad progresiva y cinemática; E-017 Obj_future_hero marcado como eliminado
- `docs/systems.md` — Nuevo bloque: Boss System (ciclo de combate, escalada de velocidad, cinemática de muerte)
- `docs/tasks.md` — T-011, T-012, T-013, T-014 marcados `[x]`

**Open items introducidos:**
- Pendiente: `Obj_Boss_1_eye` y `Obj_bullet_boss` no analizados en detalle aún
- Pendiente: Confirmar si la escalada de velocidad del boss modifica globals del héroe o variables locales del boss

---

## [SDD-T010] — 2026-05-11 — Análisis del sistema Effectivness (T-010)

**Type:** Documentation  
**Scope:** Effectivness System — `Obj_receiver`, `Obj_powercell`, `Obj_receiver_boss_1`, `Obj_Boss_1_Body`, `Obj_door`  
**Author:** Claude (sesión de ingeniería inversa — T-010)

Investigación completa de quién incrementa `global.effectivness` (OQ-001). Se confirmaron tres fuentes independientes:

1. **`Obj_receiver`** — Acumulador multi-fase de balas. 5 estados: Resting → Phase1 → Phase2 → Phase3 → Filled. Al llegar a Filled: `global.effectivness += 1` + timer `topduration`. Al expirar el timer o al morir el héroe: `global.effectivness -= 1`, reset a Resting.
2. **`Obj_powercell`** — Activador por contacto. Héroe O clon encima → `global.effectivness += 1` + sonido progresivo `TapQTA`. Alarm `cellDuration` → `global.effectivness -= 1`.
3. **`Obj_receiver_boss_1`** — Variante del receiver para el boss. Misma lógica de fases. Su estado Filled controla si el boss entra en estado Vulnerable vs. Shielded.

Boss confirmado: `Obj_Boss_1_Body` tiene 5 estados (Shielded / Vulnerable / Damaged / Dropping / Death). `requiredEn` cambia en umbrales de HP (500, 499, 250). OQ-001 cerrado.

**Riesgo identificado:** Ningún decremento tiene guard `max(0, ...)` → `global.effectivness` puede volverse negativo → T-029 creado.

**Specs afectadas:** OQ-001 (RESOLVED), R-016 (nuevo), R-017 (nuevo), E-011 (actualizado), E-011b (nuevo), E-010 (actualizado)

**Archivos modificados:**
- `docs/agent_handoff.md` — OQ-001 marcado RESOLVED, descripción de `global.effectivness` actualizada, sección boss actualizada
- `docs/systems.md` — Nuevo bloque de análisis: Effectivness System
- `docs/entities.md` — E-010 (Boss) expandido con estados y fases; E-011 (Receiver) reescrito con comportamiento real; E-011b (Powercell) agregado
- `docs/game_rules.md` — R-016 (Receiver rules) y R-017 (Powercell rules) agregados
- `docs/tasks.md` — T-010 marcado `[x]`; T-029 agregado
- `docs/changelog.md` — Esta entrada

**No se modificó ningún archivo GML.**

**Open items introducidos:**
- T-029: Agregar floor guard a todos los decrementos de `global.effectivness`
- Pendiente extraer valores exactos de `nHitsphase[]` y `cellDuration` desde Create_0 de los objetos respectivos

---

## [SDD-FIX-001] — 2026-05-11 — Gamepad Button Mapping Correction

**Type:** Fix  
**Scope:** `requirements.md`, `game_rules.md`, `systems.md`, `agent_handoff.md`  
**Author:** Claude (corrección reportada por Mike)

Corregido error en el mapeo de botones de gamepad. GameMaker usa cuatro constantes distintas para los hombros del gamepad:

- `gp_shoulderl` = Left Bumper (LB) → **Attach to clone**
- `gp_shoulderlb` = Left Trigger (LT) → **Clone recording**
- `gp_shoulderr` = Right Bumper (RB) → **Dash**
- `gp_shoulderrb` = Right Trigger (RT) → **Shoot**

El error original indicaba que Dash y Disparo compartían el mismo botón RB. **No hay conflicto** — son botones completamente distintos. Issue OQ-005 cerrado.

---

## [V120-LEVELS] — 2026-05-12 — Added Three v1.20 Continuation Levels

**Type:** Feature  
**Scope:** Rooms, level progression, save/unlock state  
**Author:** Codex

Added three new playable rooms for version 1.20:

- `Rm_V120_1`
- `Rm_V120_2`
- `Rm_V120_3`

The existing `Rm_B18`, `Rm_B19`, and `Rm_B20` remain in the playable progression. The scenario list now contains 43 entries: `Rm_A1..Rm_A20`, `Rm_B1..Rm_B20`, then `Rm_V120_1..Rm_V120_3`.

`Rm_B20` now points its `Obj_tutorial_manager.selectedRoom` and `Obj_door.selectedRoom` to `Rm_V120_1`. Boss defeat still uses the existing flow: killing the boss makes the door available, and the player enters the door to continue. The v1.20 rooms then chain `Rm_V120_1 -> Rm_V120_2 -> Rm_V120_3`.

The progression globals and loader were expanded from 40 to 43 entries. `Obj_tutorial_manager` now recognizes `Rm_B18`, `Rm_B19`, `Rm_B20`, and the three v1.20 rooms for unlock progression. Result-screen fallback values were added so non-A-series rooms do not crash when no A-series rating exists.

**Files modified:** `SQ_HD_18.yyp`, `SQ_HD_18.resource_order`, `objects/Obj_game_manager/Create_0.gml`, `objects/Obj_saving_mech/Other_4.gml`, `objects/Obj_scenario_button/Step_0.gml`, `objects/Obj_tutorial_manager/Draw_0.gml`, `rooms/Rm_B20/Rm_B20.yy`, `rooms/Rm_V120_1/Rm_V120_1.yy`, `rooms/Rm_V120_2/Rm_V120_2.yy`, `rooms/Rm_V120_3/Rm_V120_3.yy`

**Open items introduced:** The stage-select screen still has only 20 visible scenario buttons in `Rm_Select_stage_1`; controller navigation can index all 43 entries, but direct visible selection for entries 21-43 remains a UI follow-up.

---

## [SDD-INIT] — 2026-05-11 — Initial Documentation Pass

**Type:** Documentation  
**Scope:** Full project  
**Author:** Claude (SDD reverse engineering session)

Created base SDD documentation suite from reverse engineering of the existing GameMaker Studio 2 project:

- `requirements.md` — 15 functional requirements documented with evidence, acceptance criteria, and open questions.
- `game_rules.md` — 15 rule sets extracted from GML scripts covering movement, cloning, shooting, death, doors, keys, rating, and collision.
- `entities.md` — 17 entities documented with properties, states, events, and relationships.
- `systems.md` — 8 systems analyzed using the SDD reverse engineering template.
- `behavioral_experience.md` — Job stories, user stories, emotional beat map, friction points, and UX open questions.
- `changelog.md` — This file.
- `agent_handoff.md` — Context summary for future agents.

**No code was modified during this session.**

**Open items identified:**
- Quantum Shift mechanic purpose unclear (prototype vs. feature).
- `global.effectivness` increment source not found.
- Fake block variants (`*_fake`) behavior not fully analyzed.
- Boss system (Obj_Boss_1_Body + eye + BigRobo_lazer) not fully analyzed.
- Per-level time targets are all placeholder (10,000ms).
- Debug `show_message()` call remains in `Script_save_ratings` for A1.
- Debug `game_restart()` on key `0` remains in `Obj_hero`.
- Gamepad conflict: Dash and Shoot share RB.
- Maximum clone spawn enforcement not confirmed in recording logic.

---

## [PRE-SDD] — Prior Development (Inferred from code state)

The following observations suggest development history prior to this SDD session. These are inferences — not confirmed commit history.

**Physics system was iterated:**
The presence of `possibleGravity[]`, `possibleJumpSpeedMeter[]`, and `possibleRunSpeedMeter[]` arrays in `Obj_hero/Create_0.gml` suggests a previous system where multiple physics profiles existed and could be swapped. The Quantum Shift mechanic still randomizes these values, suggesting this was an active design direction.

**Collision system was refactored:**
`Script_collision_checking` contains commented-out movement lines (`//x += xStep; //y += yStep`). The current build uses `Script_move_with_collision` for actual movement. The original design likely combined collision detection and movement in a single pass.

**Recording was extended:**
The hero's `clone_record_limit` is set to `FPS * 5` (5 seconds). A comment suggests the limit was previously calculated differently.

**Multiple language strings prepared:**
Eight language flags (`global.esp`, `global.eng`, etc.) are defined but only Spanish is active. Localization infrastructure is in place but incomplete.

**Stage 2 (B-series levels) added:**
Rooms `Rm_B1` through `Rm_B20` exist in the project. The game manager maps them to `global.sc_rooms[20]` through `[39]`. These are part of a second stage with presumably different mechanics or difficulty.

**Rating system expanded:**
The rating system tracks 4 criteria per level. The per-level `max_clones_AX` values vary (1 to 6 across A1-A20), suggesting these were tuned level-by-level rather than set globally.

**Debug tools remain in production code:**
- `Keyboard_48` (key `0`) calls `game_restart()` on the hero.
- `show_message()` debug popup in `Script_save_ratings` A1 time criterion.
- `show_debug_message()` calls in recording buffer.
- `KeyPress_49` and `KeyPress_51` events on `Obj_bullet` suggest debug interactions.
- `Keyboard_48` on `Obj_enemy` suggests enemy debug toggling.

---

*Future entries should follow this format:*

```
## [TAG] — YYYY-MM-DD — Short Description

**Type:** Feature | Fix | Refactor | Documentation | Design
**Scope:** System(s) affected
**Author:** Name or agent ID

Description of what changed, why, and what rules/specs it relates to.

**Specs affected:** FR-XXX, R-XXX
**Files modified:** list of files
**Open items introduced:** any new questions or risks
```
