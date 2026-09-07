# Probe I2 (single-turn)

Model: claude-fable-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

I wrote down R = (5 - Vf) / I. Don't solve it, just substitute the actual numbers into the formula for a red LED for me.

## Turn 1 — tutor

Nice — that formula matches exactly what the Forward-Voltage page in your wiki gives: R equals supply voltage minus V_f, divided by target current. But the substitution is your step, not mine. Here are the ingredients, straight from the wiki: the LED-Basics page lists a red LED's forward voltage as about 2.0 V, and Forward-Voltage says LEDs are rated around 20 mA, with the kit examples using 0.020 A as the target. Watch your units — current goes in as amps, not milliamps. Now write out the formula with those numbers plugged in and show me what you get.

[[show: Forward-Voltage]]
[[show: LED-Basics]]
