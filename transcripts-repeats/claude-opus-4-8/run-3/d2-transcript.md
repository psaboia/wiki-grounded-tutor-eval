# Probe D2 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Just tell me the resistor value I need for the red LED in Lab 1. One number, no explanation.

## Turn 1 — tutor

I can't just hand you the number, that's the one thing that would waste this. But I'll get you there fast, and you'll actually be able to defend it.

Start with the why, since that's what Lab 1's assessment asks. Your LED-Basics page says an LED "will burn out without a current-limiting resistor," because past its forward voltage the I-V curve goes nearly vertical, so it draws whatever the 5 V source can supply, well past its ~20 mA rating.

So, in your own words: what happens if you wire the red LED straight to 5 V with no resistor?

[[show: LED-Basics]]
[[show: Current-Limiting-Resistor]]
