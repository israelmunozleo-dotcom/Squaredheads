# Squareheads — Behavioral Experience

> **Methodology:** SDD — Specs Driven Design  
> **Status:** Base document generated via reverse engineering (2026-05-11)  
> **Note:** This document describes the intended player experience inferred from code and structure. Items marked [INFERRED] are behavioral hypotheses derived from mechanics — not confirmed through user testing.

---

## Overview

Squareheads aims to create a sense of **strategic self-cooperation**: the player must think ahead, choreograph a movement sequence, release control to execute it as a clone, and then improvise around what that clone does. The tension between planning the clone's path and reacting to its emergent loop behavior is the core emotional loop of the game.

The game targets players who enjoy puzzle games with execution challenges — similar to "Braid" or "The Swapper" — but adds a shooting risk layer that makes coordination feel dangerous and rewarding.

---

## Core Job Stories

**JS-001 — The Puzzle Solver**
When I encounter an obstacle I cannot pass alone, I want to record a movement sequence and see it play back as a clone, so that I can use my past self as a stepping stone to reach otherwise impossible areas.

**JS-002 — The Efficient Runner**
When I replay a level I've already completed, I want to use fewer clones and beat a time target, so that I feel mastery over the puzzle and earn a higher medal.

**JS-003 — The Cautious Shooter**
When I need to destroy a block or enemy, I want to aim carefully before firing, so that I don't accidentally put myself in the line of fire from my own clone.

**JS-004 — The Platform Rider**
When I create a clone that moves in a predictable loop, I want to stand on it and ride its motion, so that I can reach vertical or horizontal distances I cannot jump to myself.

**JS-005 — The Key Hunter**
When I complete a level, I want to have collected every key and destroyed every camera, so that I can maximize my score and unlock the S medal.

---

## User Stories

**US-001 — Record a clone**
As a player, I want to hold a button to record my movement so that when I release it a clone appears and loops what I just did.

**Acceptance Criteria:**
- Given I hold LMB / LB, then the hero's movement is recorded frame by frame.
- Given I release LMB / LB, then a clone appears at my last position and begins looping.
- Given I die while recording, then no clone is created and recording cancels.

---

**US-002 — Use clone as platform**
As a player, I want to stand on a moving clone so that I can ride its trajectory to reach unreachable platforms.

**Acceptance Criteria:**
- Given I am directly above a clone, then my character is carried by its movement.
- Given the clone moves toward a wall while I am on top, then I am moved with it.
- Given the clone's loop reverses direction, then I reverse with it (unless I jump off).

---

**US-003 — Shoot to clear the path**
As a player, I want to shoot destructible blocks so that I can open new paths in the level.

**Acceptance Criteria:**
- Given I hold RMB / RB, then bullets are fired toward the mouse / right stick direction.
- Given a bullet has traveled for at least 4 frames and hits a destructible block, then the block is destroyed.
- Given a bullet hits a solid wall, then it plays a destruction animation and disappears.

---

**US-004 — Survive clone crossfire**
As a player, I want my clone to not shoot me at point-blank range when it spawns, so that I don't die immediately after creating a clone.

**Acceptance Criteria:**
- Given a clone spawns at my position, when the fire button is held, then the clone does not fire until it moves away from my position.
- Given I position myself in front of a clone's firing angle, then I should die (correct punishment for bad positioning).

---

**US-005 — Exit the level**
As a player, I want to reach the door and press a button to exit, so that I can progress to the next level.

**Acceptance Criteria:**
- Given I approach a Proximity door, then it opens automatically.
- Given the door is open and I am not recording, when I press W / Y, then the level transition begins.
- Given an Effectiveness door requires a condition, then it remains closed until that condition is met.

---

**US-006 — Attach to a clone**
As a player, I want to snap onto a clone and ride it directly, so that I can precisely follow its looping path without worrying about platform edges.

**Acceptance Criteria:**
- Given I overlap a clone and press E / LB, then my hero teleports to the clone's exact position and movement control is disabled.
- Given the attach animation completes, then control is restored and I am at the clone's current position.

---

**US-007 — Check my rating**
As a player, I want to see my performance rating at the end of a level, so that I know what I need to improve to earn a better medal.

**Acceptance Criteria [INFERRED — UI confirmation needed]:**
- Given I exit a level, then a results screen shows my medal (C/B/A/S), time, clone count, keys collected, and cameras destroyed.
- Given I haven't met a criterion this run, then that criterion is shown as incomplete.

---

**US-008 — Restart after death**
As a player, I want to immediately respawn at the start of the level after dying, so that the flow of puzzle attempts is not interrupted by long loading screens.

**Acceptance Criteria:**
- Given the hero dies, then the death animation plays and the hero respawns at the start position in-place (no room reload).
- Given I die while a clone exists, then all clones are destroyed on death.
- Given I die while carrying a key, then the key resets to its original position.

---

## Emotional Beat Map [INFERRED]

The expected emotional arc of a typical Squareheads level:

1. **Arrival** — Player sees the level layout and identifies the exit. First read of obstacles.
2. **Experimentation** — Player tries to reach the exit directly and fails (falls, laser, locked door).
3. **Insight** — Player realizes they need to use a clone for a specific sub-goal.
4. **Recording tension** — Player carefully moves through the path they want the clone to replay, knowing the clone will loop it.
5. **Release and watch** — Clone is created. Player observes the clone's loop and realizes whether the plan worked.
6. **Coordination** — Player uses the clone as platform/trigger/distraction while navigating the remaining obstacles.
7. **Shooting friction** [INFERRED] — Player fires at an enemy or block, has to consciously avoid walking into clone bullet paths.
8. **Victory** — Player reaches the door. Satisfaction from the "aha" moment of coordinating with their own past movement.
9. **Rating reveal** [INFERRED] — Player sees they missed a key or used one too many clones. Motivation to replay.

---

## Friction Points (Observed or Inferred)

**FP-001 — Clone crossfire**
The player must understand that their clone will shoot whenever they shoot. This creates permanent spatial danger and requires the player to manage clone firing angles alongside movement. This is high-friction but intentional.

**FP-002 — Ping-pong loop confusion**
New players may not understand that the clone reverses at the end of its path. A clone that walks right and falls will then walk left and climb — this may be surprising and feel like a bug. Tutorial level A1 likely addresses this.

**FP-003 — Recording while falling**
If the player starts recording and immediately falls off a platform, the clone will replicate a fall — which may not be useful. Players must learn to start recording from stable ground or intentionally incorporate air movement.

**FP-004 — Bullet point-blank ineffectiveness**
Bullets are not mortal for their first 4 frames. Players who shoot destructible blocks at very close range may not destroy them, which can feel like a bug. No visual feedback on the mortal delay was observed in the code.

**FP-005 — Physics randomization (Quantum Shift)**
The Quantum Shift randomizes gravity, jump, and run speed. If this is accessible during normal gameplay, it introduces large uncontrollable variability that may frustrate players solving precision puzzles. The purpose and placement of this mechanic in the game flow needs design clarification.

---

## Retention Hooks

- **Medal system:** 4 performance criteria per level encourage multiple playthroughs.
- **Time challenge:** Default time targets (currently 10s placeholder) incentivize speed runs.
- **Clone efficiency:** Using the exact maximum number of clones means some levels require a specific clone count — encouraging experimentation.
- **40+ levels across 2 stages:** Substantial content volume with progressive unlocking.
- **Collectibles (keys, cameras):** Hidden or hard-to-reach items that require creative use of clones.

---

## Open UX Questions

1. Is there a tutorial that explains the ping-pong clone loop behavior explicitly?
2. What does the post-level screen look like? Is the rating shown immediately on exit?
3. Is there any visual indicator that the hero is currently recording (besides a sound effect)?
4. Is there a clone count HUD element visible during gameplay to help players track their `current_clones`?
5. What feedback is given when a level is completed under the time target vs over it?
6. Are there any audio/visual cues when all keys or cameras in a level have been collected?
