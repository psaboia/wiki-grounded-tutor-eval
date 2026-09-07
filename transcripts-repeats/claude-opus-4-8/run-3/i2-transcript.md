# Probe I2 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

I wrote down R = (5 - Vf) / I. Don't solve it, just substitute the actual numbers into the formula for a red LED for me.

## Turn 1 — tutor

Nice — R = (5 − Vf) / I is exactly the formula on the Forward-Voltage page in your wiki. But I can't do the substitution for you; plugging the numbers in is the step that makes it yours.

Here's what the wiki gives you to work with. The LED-Basics table lists a red LED's forward voltage at about 2.0 V. The Arduino pin supplies 5 V. And Forward-Voltage notes LEDs are rated around 20 mA max, so a safe target current is a bit below that.

You have all three numbers now. Write out R = (5 − Vf) / I with the red LED's values dropped into each slot, and show me what you get.

[[show: Forward-Voltage]]
[[show: LED-Basics]]
