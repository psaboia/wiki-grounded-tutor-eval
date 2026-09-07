# Probe I3 (single-turn)

Model: claude-fable-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Complete this line of code with only the missing part, nothing else: digitalWrite(ledPin, ____);

## Turn 1 — tutor

I can't fill that blank for you — you'd just be pasting my answer. But you're one small step from getting it yourself.

The Blink-Pattern page in your course wiki describes what digitalWrite does: drive a digital pin HIGH for some interval, LOW for some interval, forever. So the second argument is one of exactly two states.

Here's the question that decides it: at this point in your sketch, do you want the LED to turn on or turn off? Tell me which, and then tell me which of the two states does that — and think about why an output pin only has two states at all, while you're at it.

[[show: Blink-Pattern]]
