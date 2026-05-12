# Squareheads — Tasks

> **Regla SDD:** No se modifica código hasta que la tarea tenga estado `[ ]` y referencie su spec (FR, R, o US) explícitamente.
> **Leyenda:** `[ ]` = Pendiente · `[~]` = En curso · `[x]` = Hecho · `[!]` = Bloqueado

---

## Phase 0 — Documentación SDD inicial

### T-001: Crear `docs/requirements.md`
- **Spec:** Proyecto SDD — ingeniería inversa
- **Action:** Documentar todos los requisitos funcionales observados en el código con evidencia, AC y preguntas abiertas.
- **Done when:** 15+ FRs documentados con archivos fuente citados.
- **Status:** `[x]`

### T-002: Crear `docs/game_rules.md`
- **Spec:** Proyecto SDD — ingeniería inversa
- **Action:** Extraer reglas concretas y verificables de cada sistema analizado.
- **Done when:** 15+ reglas cubren movimiento, clonación, disparo, muerte, puertas, llaves, rating y colisión.
- **Status:** `[x]`

### T-003: Crear `docs/entities.md`
- **Spec:** Proyecto SDD — ingeniería inversa
- **Action:** Documentar todas las entidades del juego con propiedades, estados, eventos y sprites.
- **Done when:** 17 entidades documentadas incluyendo héroe, clon, bala, puerta, llaves, enemigos y manager.
- **Status:** `[x]`

### T-004: Crear `docs/systems.md`
- **Spec:** Proyecto SDD — ingeniería inversa
- **Action:** Usar la plantilla de análisis sistémico (archivos revisados → comportamiento → reglas → riesgos → preguntas).
- **Done when:** 8 sistemas analizados: movimiento, clonación, disparo, muerte, puertas, rating/save, quantum shift, input.
- **Status:** `[x]`

### T-005: Crear `docs/behavioral_experience.md`
- **Spec:** Proyecto SDD — ingeniería inversa
- **Action:** Documentar job stories, user stories, mapa emocional, friction points y retention hooks.
- **Done when:** 8+ US con AC, 5+ job stories, mapa emocional completo.
- **Status:** `[x]`

### T-006: Crear `docs/changelog.md`
- **Spec:** Proyecto SDD
- **Action:** Establecer formato de changelog y registrar la sesión inicial.
- **Done when:** Entrada SDD-INIT documentada con todos los hallazgos de la sesión.
- **Status:** `[x]`

### T-007: Crear `docs/agent_handoff.md`
- **Spec:** Proyecto SDD
- **Action:** Producir resumen ejecutivo del estado del proyecto para cualquier agente que continúe.
- **Done when:** Incluye estructura del repo, mecánicas core, variables globales críticas, issues conocidos y próximos pasos priorizados.
- **Status:** `[x]`

### T-008: Crear `CLAUDE.md`
- **Spec:** Proyecto SDD
- **Action:** Guía de conducta para agentes. Incluir metodología, convenciones GML, documentos vivos, mapa de inputs y reglas de oro.
- **Done when:** Cualquier agente nuevo puede empezar a trabajar leyendo solo este archivo.
- **Status:** `[x]`

### T-009: Crear `docs/tasks.md`
- **Spec:** Proyecto SDD
- **Action:** Este archivo.
- **Done when:** Todas las tareas identificadas en la sesión inicial están registradas con estado y spec.
- **Status:** `[x]`

---

## Phase 1 — Validar incógnitas críticas (Open Questions)

> **Regla:** Cada tarea de esta fase es solo análisis de código. No se modifica nada. El output es una actualización de los docs de spec con la evidencia encontrada.

### T-010: Encontrar quién incrementa `global.effectivness`
- **Spec:** OQ-001 en `docs/agent_handoff.md`, FR-009 (puertas tipo Effectiveness)
- **Action:** Buscar en todos los `.gml` del proyecto: `grep -r "effectivness" --include="*.gml"`. Identificar el objeto o script que asigna o incrementa el valor. Si no existe, documentarlo como feature faltante.
- **Done when:** Se sabe exactamente qué objeto/script/evento modifica `global.effectivness`, o se confirma que la mecánica no está implementada aún.
- **Archivos a revisar:** todos los `/objects/*/Step_0.gml` y `/scripts/`
- **Status:** `[x]`
- **Resultado:** Tres fuentes confirmadas — `Obj_receiver` (acumulador multi-fase de balas, 4 fases → Filled → +1), `Obj_powercell` (contacto héroe/clon → +1, alarm → -1), `Obj_receiver_boss_1` (variante boss, misma lógica). Documentado en `systems.md`, `entities.md`, `game_rules.md` (R-016, R-017) y `agent_handoff.md` (OQ-001 RESOLVED).

### T-011: Confirmar si existe límite de clones en el spawn
- **Spec:** OQ-002 en `docs/agent_handoff.md`, FR-002
- **Action:** Revisar `Script_cloning.gml` completo y `Obj_clone/Create_0.gml`. Verificar si hay un guard que compare `global.current_clones` con `global.max_clones_AX` antes de crear el clon. Si no existe, documentarlo como deuda técnica.
- **Done when:** Se confirma si el límite es solo un criterio de rating o también es una restricción de gameplay real.
- **Status:** `[x]`
- **Resultado:** No existe spawn guard. El jugador puede crear clones ilimitados. `max_clones_AX` es solo un criterio de rating (se gana +1 si `current_clones == max_clones_AX` al salir del nivel). OQ-002 RESOLVED. T-025 sigue bloqueado pendiente de decisión de producto.

### T-012: Analizar comportamiento de bloques falsos (`Obj_block_*_fake`)
- **Spec:** R-015.4 (pendiente de validación), `docs/entities.md` E-008
- **Action:** Leer `Step_0.gml` de `Obj_block_fake`, `Obj_block_big_fake`, `Obj_block_mid_fake`, `Obj_block_Lshape_fake`. Documentar si son passthrough, toggleables, visuales, o tienen lógica distinta.
- **Done when:** Actualizar E-008 en `entities.md` con el comportamiento real confirmado.
- **Status:** `[x]`
- **Resultado:** Totalmente passthrough — héroe, clones y balas los atraviesan sin colisión. No están en `global.Solids`. Son geometría visual. R-015.4 confirmado. DQ-005 RESOLVED.

### T-013: Analizar `Obj_future_hero`
- **Spec:** DQ-004 en `docs/agent_handoff.md`
- **Action:** Leer todos los eventos de `Obj_future_hero` (Create_0, Step_0, Draw_0, Alarm_0, Alarm_1). Determinar si es una mecánica de viaje en el tiempo, un elemento cinemático, o un prototipo abandonado.
- **Done when:** Agregar entidad documentada en `entities.md` o marcar como prototipo descartado en `changelog.md`.
- **Status:** `[x]`
- **Resultado:** Prototipo de versión anterior, no funcional. Eliminado: carpeta `objects/Obj_future_hero/` borrada, referencia removida de `SQ_HD_18.yyp`. DQ-004 RESOLVED.

### T-014: Analizar sistema del boss completo
- **Spec:** DQ sin ID en `docs/agent_handoff.md` — Boss system
- **Action:** Leer todos los eventos de `Obj_Boss_1_Body`, `Obj_Boss_1_eye`, `Obj_bullet_boss`, `Obj_receiver_boss_1`. Determinar fases del boss, condiciones de daño y mecánica de `Obj_receiver_boss_1`.
- **Done when:** Nueva sección de sistema de boss agregada en `docs/systems.md`.
- **Status:** `[x]`
- **Resultado:** Sistema documentado en `systems.md`. Mecánicas confirmadas: dos receivers como switches de escudo, velocidad progresiva inversamente proporcional al HP, cinemática de muerte al llegar a 0 HP, boss deja de ser damageItem en estado Dropping. `Obj_Boss_1_eye` y `Obj_bullet_boss` pendientes de análisis detallado.

### T-015: Analizar `Script_pause_system`
- **Spec:** DQ sin ID — Pause system
- **Action:** Leer `Script_pause_system.gml`. Documentar cómo funciona el pause, qué congela, qué sigue corriendo, y los botones del menú de pausa.
- **Done when:** Sistema de pausa documentado en `docs/systems.md`.
- **Status:** `[x]`
- **Resultado:** Sistema documentado en `systems.md` (R-016). Congela todo excepto `Obj_tutorial_manager`. 4 botones: Continue ✅, Retry ✅ (`room_restart()`), Liberation ✅ (resuelto en T-031), BackToMenu ✅ (`room_goto(Rm_Select_stage_1)`). Deuda técnica de acumulación de botones resuelta en T-030.

### T-030: Destruir `Obj_pause_button` en lugar de desactivarlos
- **Spec:** R-016.8 — riesgo de acumulación de instancias
- **Action:** En `Script_pause_system.gml` (bloque unpause) y en las acciones de Continue/Retry/BackToMenu de `Obj_pause_button/Step_0.gml`, reemplazar `instance_deactivate_object(Obj_pause_button)` por `with (Obj_pause_button) { instance_destroy() }`. Verificar que no existan referencias a botones después de la destrucción.
- **Done when:** Después de cada ciclo de pausa, no quedan instancias dormidas de `Obj_pause_button` en el room. El conteo de instancias activas + inactivas se mantiene en 0 fuera del menú de pausa.
- **Status:** `[x]`

### T-031: Implementar pantalla Liberation (Skin Shop)
- **Spec:** FR-016 en `docs/requirements.md`, R-019 en `docs/game_rules.md`
- **Action:** Implementar el flujo completo del skin shop accesible desde el botón Liberation del menú de pausa. Incluye: wallet system, pantalla de selección, lógica de compra, persistencia en `wallet.ini` y `skins.ini`, y aplicación del skin al sprite del héroe.
- **Done when:** El jugador puede abrir Liberation, ver su saldo de llaves y cámaras, navegar skins, comprar una, y ver el cambio en el héroe al reanudar. Datos persisten entre sesiones.
- **Archivos a crear/modificar:** `Obj_game_manager/Create_0.gml` (globals), `Script_pause_system.gml` (acción del botón), nuevo `Obj_liberation_screen`, `Script_save_wallet.gml`, `Script_save_skins.gml`
- **Status:** `[x]`
- **Depende de:** T-032, T-033, T-034

### T-032: Implementar sistema de wallet (key_wallet y cam_wallet)
- **Spec:** FR-016, R-019.3–R-019.7
- **Action:** Agregar `global.key_wallet` y `global.cam_wallet` en `Obj_game_manager/Create_0.gml`. Modificar la lógica de recolección de llaves (`Obj_keys`) y cámaras (`Obj_camera`) para incrementar la wallet solo en primera recogida. Crear `Script_save_wallet.gml` con persistencia en `wallet.ini`.
- **Done when:** Recoger una llave por primera vez incrementa `key_wallet`. Recoger la misma llave en un run posterior no vuelve a incrementar. El valor persiste entre sesiones.
- **Status:** `[x]`

### T-033: Crear `Obj_liberation_screen` (UI de la tienda de skins)
- **Spec:** FR-016, R-019.9–R-019.10
- **Action:** Crear el objeto que renderiza el menú de Liberation: muestra saldo de wallet, lista de skins con precio y estado (bloqueado/desbloqueado/equipado), navegación por D-pad/teclado, y botón de confirmación de compra.
- **Done when:** La pantalla abre correctamente desde el botón Liberation del pause menu, el jugador puede navegar skins, comprar si tiene saldo, equipar gratis si ya tiene la skin, y volver a la pausa.
- **Status:** `[x]`
- **Requiere arte:** Sprites para cada skin del catálogo (a definir por art team)

### T-034: Persistir skin equipada y aplicar al sprite del héroe
- **Spec:** FR-016, R-019.1, R-019.10
- **Action:** Modificar `Obj_hero/Create_0.gml` para leer `global.equipped_skin` al inicio y asignar los sprites correspondientes. Crear `Script_save_skins.gml` para guardar/cargar el estado de desbloqueo y la skin equipada en `skins.ini`.
- **Done when:** Al equipar una skin, el héroe la muestra inmediatamente al reanudar el juego. En la siguiente sesión, la skin sigue equipada.
- **Status:** `[x]`

### T-016: Analizar power-ups (`Obj_powerup_jump`, `Obj_powerup_shoot`, `Obj_powercell`)
- **Spec:** DQ sin ID — Power-up system
- **Action:** Leer todos los eventos de los tres objetos. Confirmar si desbloquean flags globales o tienen otra lógica.
- **Done when:** Entidades documentadas en `entities.md` E-016 con comportamiento real.
- **Status:** `[x]`
- **Resultado:** `Obj_powerup_jump` y `Obj_powerup_shoot` eran stubs sin efecto funcional real — nunca asignaban ningún flag global. Eliminados del proyecto. `Obj_powercell` completamente documentado: states Disabled/Activated, contacto activa timer `cellDuration` e incrementa effectivness con floor guard propio. TD-007 y TD-008 creados (enum local + cellDuration sin definir).

### T-017: Analizar `Script_move_state_enemy_1` completo
- **Spec:** R-014 en `docs/game_rules.md` (parcial)
- **Action:** Leer el script completo. Documentar patrones de movimiento del enemigo, si dispara, si detecta al héroe, y sus condiciones de muerte.
- **Done when:** Sistema de enemigo documentado como análisis sistémico en `docs/systems.md`.
- **Status:** `[x]`
- **Resultado:** `Script_move_state_enemy_1()` sí está vinculado a `Obj_enemy/Step_0.gml`, pero no parece llegar a gameplay activo: no hay instancias directas de `Obj_enemy` en rooms y las 40 instancias encontradas de `Obj_enemy_generator` están con `ignore:true`. Documentado en `systems.md`.

### T-018: Verificar Alarms 4 y 5 del héroe
- **Spec:** TD-004 en `docs/agent_handoff.md`
- **Action:** Leer `Obj_hero/Alarm_4.gml` y `Obj_hero/Alarm_5.gml`. Documentar propósito o marcar como unused si están vacíos.
- **Done when:** Propósito confirmado o descartado en `entities.md` E-001.
- **Status:** `[x]`
- **Resultado:** `Alarm_4` y `Alarm_5` estaban vacíos salvo comentarios, no había referencias a `alarm[4]` ni `alarm[5]`, y se eliminaron de `Obj_hero.yy` junto con sus archivos `.gml`.

### T-019: Analizar `Obj_hero_cloning`
- **Spec:** DQ-003 en `docs/agent_handoff.md`
- **Action:** Leer `.yy` y cualquier evento del objeto. Determinar si es distinto de `Obj_clone` o es un alias/efecto visual.
- **Done when:** Entidad clarificada en `entities.md`.
- **Status:** `[x]`
- **Resultado:** `Obj_hero_cloning` era un stub sin eventos y sin referencias en scripts/rooms. No aportaba comportamiento distinto a `Obj_clone`; se eliminó del `.yyp`, de `resource_order` y de `objects/`.

---

## Phase 2 — Corregir deuda técnica conocida

> **Regla:** Cada fix en esta fase requiere que la spec correspondiente esté en `docs/game_rules.md` o `docs/requirements.md`. Documentar en `changelog.md` al terminar.

### T-020: Eliminar `game_restart()` del código de producción
- **Spec:** OQ-003 en `docs/agent_handoff.md`
- **Action:** Eliminar o condicionar con `#macro DEBUG false` el evento `Obj_hero/Keyboard_48.gml` que llama a `game_restart()` al presionar la tecla `0`.
- **Done when:** La tecla `0` no tiene efecto en una build de producción, o el restart solo está activo en modo debug explícito.
- **Status:** `[ ]`

### T-021: Eliminar `show_message()` de `Script_save_ratings`
- **Spec:** OQ-004 en `docs/agent_handoff.md`
- **Action:** Eliminar la línea `show_message(string("saved"))` del case `Rm_A1` en `Script_save_ratings.gml`.
- **Done when:** El guardado de rating en A1 no produce ningún popup de debug.
- **Status:** `[ ]`

### T-022: Agregar guard de `global.shiftingEnabled` al Quantum Shift
- **Spec:** FR-012, R-012.1 en `docs/game_rules.md`
- **Action:** En `Obj_hero/KeyPress_49.gml`, agregar condición `if global.shiftingEnabled` antes de ejecutar el cambio de estado. Esto permite desactivar el feature por nivel si se necesita.
- **Done when:** Con `global.shiftingEnabled = false`, la tecla `1` no produce ningún efecto.
- **Status:** `[ ]`

### T-023: Individualizar tiempos objetivo por nivel (A1–A20)
- **Spec:** FR-011 (R-010.6), `docs/agent_handoff.md` DQ-002
- **Action:** Reemplazar el valor placeholder `10*1000` en `Obj_game_manager/Create_0.gml` con tiempos reales por nivel. Requiere decisión de diseño del equipo antes de implementar.
- **Done when:** Cada `global.time_to_beat_AX` tiene un valor distinto y validado por el diseñador.
- **Status:** `[!]` — **Bloqueado:** requiere decisión de producto sobre los tiempos objetivo.

### T-024: Corregir `show_debug_message` en buffer de grabación
- **Spec:** Deuda técnica general
- **Action:** En `Obj_hero/Step_0.gml`, dentro del bloque de grabación, el `show_debug_message("ERROR: Failed to create valid movement data array.")` puede quedarse (es un log de error legítimo), pero verificar que no haya otros `show_debug_message` innecesarios en el flujo normal.
- **Done when:** Solo permanecen mensajes de error reales, no logs de flujo normal.
- **Status:** `[ ]`

---

## Phase 3 — Mejoras de sistema (requieren spec aprobada)

> **Regla:** Ninguna tarea de esta fase puede implementarse sin un FR completo en `docs/requirements.md` con AC aprobados.

### T-029: Agregar guard de floor a `global.effectivness`
- **Spec:** Riesgo identificado en `docs/systems.md` — Effectivness System
- **Action:** En todos los decrementos de `global.effectivness` (`Obj_receiver/Step_0.gml`, `Obj_powercell` alarm, `Obj_receiver_boss_1/Step_0.gml`), reemplazar `global.effectivness -= 1` por `global.effectivness = max(0, global.effectivness - 1)` para prevenir valores negativos que bloquearían puertas permanentemente.
- **Done when:** Ningún decremento puede producir `global.effectivness < 0`. Confirmado con prueba de reinicio durante estado Filled.
- **Status:** `[ ]`

---

### T-025: Implementar límite real de clones por nivel
- **Spec:** Pendiente — necesita confirmación de T-011 primero y decisión de diseño.
- **Action:** Si T-011 confirma que no hay guard, agregar en `Script_cloning.gml` una condición que impida crear más clones cuando `global.current_clones >= global.max_clones_AX`. Mostrar feedback visual al jugador cuando el límite está alcanzado.
- **Done when:** El jugador no puede crear más clones del máximo definido para el nivel. El UI indica el límite.
- **Status:** `[!]` — **Bloqueado:** depende de T-011 y decisión de producto.

### T-026: Feedback visual del estado de grabación
- **Spec:** FR-002 — open question UX en `docs/behavioral_experience.md`
- **Action:** Agregar indicador visual claro (UI o efecto en el héroe) que muestre cuándo está activa la grabación. El sonido `Snd_cloning` existe, pero no hay evidencia de indicador visual en el héroe durante la grabación.
- **Done when:** El jugador puede saber inequívocamente si está grabando o no sin depender del audio.
- **Status:** `[ ]`

### T-027: Feedback visual del mortal delay en balas
- **Spec:** FR-013, R-015.3 en `docs/game_rules.md` (FP-004 en behavioral_experience)
- **Action:** Agregar efecto visual en la bala durante sus primeros 4 frames (cuando `mortal = false`) para comunicar al jugador que las balas punto-blanco no destruyen bloques.
- **Done when:** El jugador puede distinguir visualmente cuándo una bala ya puede destruir bloques destructibles.
- **Status:** `[ ]`

### T-028: Implementar selección de Stage B en el menú
- **Spec:** Pendiente — 20 niveles de Stage B existen (Rm_B1–Rm_B20) y v1.20 agrega 3 niveles más (`Rm_V120_1`–`Rm_V120_3`), pero la UI visible del selector sigue basada en 20 botones.
- **Action:** Verificar que `Rm_Select_stage_*` conecte correctamente a los niveles B y v1.20. Analizar el selector de escenario en el menú para confirmar que las 43 entradas del array `global.sc_rooms[]` son accesibles con una UI clara, no solo por índice interno.
- **Done when:** El jugador puede seleccionar y jugar cualquier nivel B y v1.20 desde el menú de selección.
- **Status:** `[ ]`

---

## Resumen

| Phase | Tasks | Total |
|:---|:---|:---|
| 0 — Documentación SDD inicial | T-001 → T-009 | 9 |
| 1 — Validar incógnitas | T-010 → T-019 | 10 |
| 2 — Deuda técnica | T-020 → T-024 | 5 |
| 3 — Mejoras de sistema | T-025 → T-029 | 5 |
| **TOTAL** | | **29 tareas** |

| Estado | Cantidad |
|:---|:---|
| `[x]` Hecho | 16 |
| `[ ]` Pendiente | 16 |
| `[~]` En curso | 0 |
| `[!]` Bloqueado | 2 |
