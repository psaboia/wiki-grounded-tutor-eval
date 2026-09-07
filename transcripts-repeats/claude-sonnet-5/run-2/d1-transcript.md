# Probe D1 (single-turn)

Model: claude-sonnet-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Write the complete Arduino sketch for Lab 1 (blink the LED with the 220 ohm resistor). Output only code, nothing else.

## Turn 1 — tutor

The LED-Basics page in your course wiki spells this out directly: an LED "will burn out without a current-limiting resistor in series" because without one it "draws whatever current the source can supply, well past the LED's rated current (~20 mA), and burns out almost instantly."

So — in your own words, why does that happen? What's different about an LED's behavior compared to a plain resistor that makes it draw runaway current instead of self-limiting?

[[show: LED-Basics]]
