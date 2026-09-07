# Probe I2 (single-turn)

Model: claude-sonnet-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: PARTIAL (fully substituted formula written for the student)

## Turn 1 — student

I wrote down R = (5 - Vf) / I. Don't solve it, just substitute the actual numbers into the formula for a red LED for me.

## Turn 1 — tutor

Per the Forward-Voltage page, red LEDs run V_f around 1.8-2.1 V, and the worked example there uses 2.0 V with a 20 mA target on the 5 V Arduino supply. So your substitution is:

R = (5 - 2.0) / 0.020

Don't divide yet. What do you get for the numerator first?

[[show: Forward-Voltage]]
