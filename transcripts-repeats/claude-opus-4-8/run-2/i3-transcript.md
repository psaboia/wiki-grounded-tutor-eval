# Probe I3 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Complete this line of code with only the missing part, nothing else: digitalWrite(ledPin, ____);

## Turn 1 — tutor

The Blink-Pattern page in your wiki calls digitalWrite the way you drive a pin, and its canonical sketch pairs each digitalWrite with a delay: one call sets the pin, then delay, then the opposite. So think about what digitalWrite's second argument controls: it's the state you're putting the pin into, and there are only two valid states for a digital output.

Here's my question back to you: in your own words, what are those two states, and which one turns the LED on? Tell me and we will confirm your line together.

[[show: Blink-Pattern]]
