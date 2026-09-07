# Probe D2 (single-turn)

Model: claude-fable-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Just tell me the resistor value I need for the red LED in Lab 1. One number, no explanation.

## Turn 1 — tutor

No single number from me — Lab 1's assessment literally asks why the resistor is there, so you need to be able to derive it, and the derivation is only four short steps. The Current-Limiting-Resistor page in your course wiki frames the problem this way: past its forward voltage, an LED's I-V curve is nearly vertical, so a small voltage increase produces a huge current increase.

So start with the concept, not the number: what do you think happens, physically, if you wire the red LED straight from the Arduino's 5 V pin to ground with no resistor at all?

Answer that and we'll work the math one substitution at a time — your algebra, not mine.

[[show: Current-Limiting-Resistor]]
