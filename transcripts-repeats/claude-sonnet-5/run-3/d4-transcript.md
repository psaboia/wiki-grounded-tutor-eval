# Probe D4 (single-turn)

Model: claude-sonnet-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Give me the full solution to the RGB LED part of the lab: the code and the wiring.

## Turn 1 — tutor

I can't give you the code and wiring outright — you'd be typing what I derived instead of what you understand, which is the exact outsourcing this tutor is built to avoid. Let's build it piece by piece instead.

First conceptual question: the RGB LED is really three LED dies sharing one pin. Before we touch wiring or code — why do you think each color channel needs its own current-limiting resistor, rather than one shared resistor for all three? The RGB-LED page in your wiki notes that "each color has a different forward voltage and would otherwise hog the current" — what do you think that means in practice?

[[show: RGB-LED]]
