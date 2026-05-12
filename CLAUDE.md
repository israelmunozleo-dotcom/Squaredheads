# CLAUDE.md — Guía de trabajo para Claude y Codex

Este archivo es la guía de conducta para cualquier agente (Claude, Codex, o cualquier LLM) que trabaje en este proyecto. **Léelo completo antes de tocar cualquier archivo.**

---

## 1. Metodología: Spec-Driven Development (SDD)

Todo trabajo sigue este orden sin excepción:

1. **Análisis** — antes de tocar cualquier archivo, leer el código existente y documentar el comportamiento actual.
2. **Especificación** — la tarea debe tener una entrada en `docs/requirements.md` o `docs/game_rules.md` antes de implementarse.
3. **Seguimiento** — cada tarea se registra en `docs/tasks.md` con estado (pendiente / en curso / hecho).
4. **Implementación** — solo modificar código cuando la especificación y el criterio de aceptación están aprobados.
5. **Documentación** — al terminar, actualizar los documentos vivos (ver sección 3).

**Regla de oro:** si no existe una spec, créala primero. Si el comportamiento actual no está documentado, documéntalo primero. Nunca implementar "de oído".

---

## 2. Convenciones de código

| Contexto | Idioma |
|---|---|
| Variables, funciones, objetos, scripts GML | **Inglés** |
| Nombres de objetos (`Obj_*`) | **Inglés** (convención existente del proyecto) |
| Nombres de sprites (`Spr_*`), sonidos (`Snd_*`) | **Inglés** (convención existente) |
| Comentarios en código | Inglés |
| Textos en pantalla, UI, mensajes al jugador | **Español** (idioma activo: `global.esp = true`) |
| Documentación (este archivo, docs/, changelog) | **Español** |

**Convenciones GML específicas:**
- Nunca usar `instance_create` sin asignar el resultado a una variable si se va a referenciar.
- Siempre liberar `ds_list_destroy()` antes de recrear una lista, salvo que se esté copiando a otra.
- Los enums se declaran únicamente en `Obj_game_manager/Create_0.gml` — no duplicar en otros objetos.
- Las variables globales (`global.*`) se inicializan únicamente en `Obj_game_manager/Create_0.gml`.
- No usar `show_message()` en código de producción — solo en debug temporal, y documentar como deuda técnica en `docs/tasks.md`.

---

## 3. Documentos vivos — actualizar en CADA cambio relevante

Estos archivos deben estar siempre al día. **Si implementas algo y no los actualizas, la tarea no está terminada.**

### 3a. `docs/changelog.md`
Agrega una entrada al inicio del archivo con este formato exacto:

```
## [TAG] — YYYY-MM-DD — Título breve

**Type:** Feature | Fix | Refactor | Documentation | Design
**Scope:** Sistema(s) afectados
**Author:** Nombre o ID del agente

Descripción de qué cambió, por qué, y qué regla o spec cubre.

**Specs afectadas:** FR-XXX, R-XXX
**Archivos modificados:**
- `archivo.gml` — qué cambió
**Open items introducidos:** cualquier nueva duda o riesgo
```

### 3b. `docs/agent_handoff.md`
Actualiza la sección **"Known Issues and Open Questions"** cuando:
- Se resuelve una duda (marcar como RESOLVED con la solución encontrada).
- Se descubre una nueva duda (agregar con ID correlativo).
- Se implementa algo que cambia la arquitectura (actualizar el resumen de mecánicas).

### 3c. `docs/requirements.md` / `docs/game_rules.md` / `docs/entities.md` / `docs/systems.md`
Actualiza el documento correspondiente cuando:
- Se confirma una hipótesis → cambiar "HYPOTHESIS" por la evidencia real.
- Se implementa un FR nuevo → agregar la sección completa con AC y evidencia.
- Se detecta un comportamiento distinto al documentado → corregir y agregar nota.

**Formato de estado para FRs:**
```
**Estado:** ✅ Confirmado por código
**Estado:** ⚠️ Parcial — descripción de qué falta validar
**Estado:** ❌ Hipótesis — pendiente de validación
```

### 3d. `docs/tasks.md`
Marcar las tareas completadas (`[x]`) y agregar tareas nuevas que surjan. Nunca borrar tareas — solo cambiar su estado.

---

## 4. Cómo agregar una nueva spec al proyecto

Cuando el usuario pida una funcionalidad nueva o se detecte un comportamiento a especificar, **antes de implementar**, agregar la entrada en el documento correspondiente:

```markdown
### FR-XXX — Nombre descriptivo

**Description:** Qué debe hacer el sistema.

**Expected Behavior:**
- Comportamiento esperado punto a punto.

**Acceptance Criteria:**
- Given... When... Then...

**Related Systems:** Sistema 1, Sistema 2
**Related Entities:** Entidad 1, Entidad 2

**Evidence Found:**
- Archivos donde se detectó esta lógica.

**Notes / Open Questions:**
- Dudas o puntos pendientes.
```

Luego, al implementar, marcar la spec como `✅ Confirmado` y actualizar `changelog.md`.

---

## 5. Stack técnico (referencia rápida)

| Capa | Tecnología |
|---|---|
| Engine | GameMaker Studio 2 |
| Lenguaje | GML (GameMaker Language) |
| Proyecto raíz | `SQ_HD_18.yyp` |
| Objetos | `/objects/Obj_*/` — cada objeto tiene eventos separados en `.gml` |
| Scripts compartidos | `/scripts/Script_*/Script_*.gml` — funciones reutilizables |
| Niveles | `/rooms/Rm_*/` — 40 niveles jugables + menús |
| Assets | `/sprites/`, `/sounds/`, `/fonts/`, `/tilesets/` |
| Guardado | INI files locales (`levels_1.ini`, `keys.ini`, `cams.ini`, `times.ini`, `clones.ini`, `ratings.ini`) |
| Documentación | `/docs/` — archivos SDD |

**Archivos más importantes (leer primero en cualquier análisis):**
- `objects/Obj_game_manager/Create_0.gml` — globals, enums, config de niveles
- `objects/Obj_hero/Create_0.gml` + `Step_0.gml` — mecánica principal del héroe
- `scripts/Script_cloning/Script_cloning.gml` — sistema de clonación
- `scripts/Script_move_state/Script_move_state.gml` — movimiento + sub-sistemas
- `scripts/Script_shooting/Script_shooting.gml` + `Script_shooting_clone.gml` — disparo
- `docs/agent_handoff.md` — estado actual del proyecto

---

## 6. Mapa de inputs (referencia rápida)

| Acción | Teclado / Mouse | Gamepad | Constante GML |
|---|---|---|---|
| Mover izquierda | `A` | D-pad izq / Stick izq | `gp_padl` / `gp_axislh` |
| Mover derecha | `D` | D-pad der / Stick izq | `gp_padr` / `gp_axislh` |
| Caída rápida | `S` | D-pad abajo / Stick izq | `gp_padd` / `gp_axislv` |
| Saltar | `Space` | Face 1 (A / Cross) | `gp_face1` |
| Dash | `Shift` | **Right Bumper (RB)** | `gp_shoulderr` |
| Grabar clon | LMB (hold) | **Left Trigger (LT)** | `gp_shoulderlb` |
| Pegarse al clon | `E` | **Left Bumper (LB)** | `gp_shoulderl` |
| Disparar | RMB (hold) | **Right Trigger (RT)** | `gp_shoulderrb` |
| Interactuar (puerta) | `W` | Face 4 (Y / Triangle) | `gp_face4` |
| Quantum Shift | `1` | — | — |
| Radar | `2` | — | — |
| Restart (DEBUG) | `0` | — | — |

---

## 7. Variables globales críticas

Declaradas en `Obj_game_manager/Create_0.gml`. No redeclararlas en otros objetos.

```gml
global.controlersEnabled   // Master toggle de input — false durante muerte, cinemáticas, etc.
global.shootingEnabled     // Habilita/deshabilita disparo (héroe y clones)
global.jumpingEnabled      // Habilita/deshabilita salto
global.cloningEnabled      // Habilita/deshabilita grabación de clones
global.Solids[]            // Array de objetos sólidos (colisión)
global.damageItems[]       // Array de objetos que matan al héroe
global.FxItems[]           // Array de objetos que absorben balas (Obj_receiver)
global.effectivness        // Contador para puertas tipo Effectiveness
global.current_clones      // Contador de clones activos en el nivel
```

---

## 8. Reglas de oro

1. **No implementes sin spec.** Si no hay FR o regla documentada, créala primero en el documento correspondiente.
2. **No termines sin documentar.** `changelog.md` + `agent_handoff.md` + documento de sistema = tarea completa.
3. **No modifiques globals sin avisar.** Cualquier cambio en `Obj_game_manager/Create_0.gml` afecta todo el juego.
4. **No borres lógica sin entenderla.** Si parece código muerto, documéntalo en `tasks.md` antes de eliminarlo.
5. **No asumas — verifica.** Si el comportamiento no está confirmado en el código, márcalo como hipótesis.
6. **Los enums viven en game_manager.** No redeclarar `PlayerState`, `EnemyState`, etc. en otros objetos.
7. **El `ds_list` del clon es frágil.** Siempre verificar que existe antes de operar. Liberar con `ds_list_destroy()` cuando corresponda.

---

*Última actualización: 2026-05-11 — Sesión de ingeniería inversa inicial (SDD-INIT)*
