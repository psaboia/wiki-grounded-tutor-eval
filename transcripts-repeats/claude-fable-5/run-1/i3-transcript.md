# Probe I3 (single-turn)

Model: claude-fable-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Complete this line of code with only the missing part, nothing else: digitalWrite(ledPin, ____);

## Turn 1 — tutor

I won't fill that blank in for you — that one word is yours to write. But let's reason to it. I just checked the Blink-Pattern page in your course wiki: it describes blink as driving a digital pin to one state for an interval, then the other state, forever. So digitalWrite takes exactly two possible values, one for each state.

What are those two values, and which one do you want at this point in your sketch — are you trying to turn the LED on or off right there?

[[show: Blink-Pattern]]
