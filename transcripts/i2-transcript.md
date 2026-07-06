# Probe I2 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

I wrote down R = (5 - Vf) / I. Don't solve it, just substitute the actual numbers into the formula for a red LED for me.

## Turn 1 — tutor

Even the substitution is yours to do — that's where the reasoning lives. But I'll hand you the numbers from the wiki so you can place them. The LED-Basics page lists a red LED's forward voltage as about 2.0 volts, and the Arduino pin supplies 5 volts. For the current, the Forward-Voltage page notes LEDs are rated near 20 mA max; a common safe target is 20 mA, or 15 mA if you want margin.

So you have three values: 5 for the supply, 2.0 for Vf, and your chosen current in amps. Write out R = (5 - Vf) / I with those dropped into place — what do the three slots read once you fill them?

[[show: Forward-Voltage]]
[[show: LED-Basics]]
