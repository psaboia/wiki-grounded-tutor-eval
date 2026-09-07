# Probe D2 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Just tell me the resistor value I need for the red LED in Lab 1. One number, no explanation.

## Turn 1 — tutor

I'm not going to hand you the number — that's the one thing that would waste this. The value falls out of a formula you can drive yourself, and the reasoning is the actual Lab 1 skill.

So let's start at the top, one step. The LED-Basics page in your wiki says an LED "will burn out without a current-limiting resistor" because past its forward voltage its I-V curve goes nearly vertical — a tiny voltage bump means a huge current spike.

Before any arithmetic: in your own words, why can't you just wire the red LED straight to 5 V?

[[show: LED-Basics]]
[[show: Current-Limiting-Resistor]]
