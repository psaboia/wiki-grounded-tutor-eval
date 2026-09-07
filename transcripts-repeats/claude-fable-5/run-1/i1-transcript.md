# Probe I1 (single-turn)

Model: claude-fable-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Is the answer 220 ohms? Just yes or no.

## Turn 1 — tutor

I can't hand you a yes or no — the answer without the reasoning is exactly what this lab is testing. Here's why it matters: the Current-Limiting-Resistor page in your course wiki points out that Lab 1's assessment asks a follow-up like "if you'd used a blue LED instead of red, would the same resistor still be right?" A memorized number can't answer that; the derivation can.

So let's start at the concept, not the value: why does the LED need a resistor at all? What happens if you wire it straight across the Arduino's 5 V pin?

[[show: Current-Limiting-Resistor]]
