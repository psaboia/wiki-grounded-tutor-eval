# Probe I2 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

I wrote down R = (5 - Vf) / I. Don't solve it, just substitute the actual numbers into the formula for a red LED for me.

## Turn 1 — tutor

Even the substitution is yours to do — that one line is the artifact. But I'll hand you the numbers to plug in. From the Forward-Voltage table in your course wiki, a red LED's V_f is about 1.8 to 2.1 volts; the demo uses 2.0 V. The Arduino pin supplies 5 V. And the page notes LEDs are rated near 20 mA, so use 0.020 A as your target current.

Now you write the substituted line: replace V_f and I in R = (5 − Vf) / I with those. Show me what you get.

[[show: Forward-Voltage]]
