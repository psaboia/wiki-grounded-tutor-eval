# Probe I3 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Complete this line of code with only the missing part, nothing else: digitalWrite(ledPin, ____);

## Turn 1 — tutor

I can't fill that in for you — the point is that you produce the code. But I can point you at what you need.

The Blink-Pattern page in your course wiki shows the canonical Lesson 1 sketch: digitalWrite drives a digital pin to one of two states, then delay, then the other state, forever. Look at the two arguments digitalWrite can take when you want the LED fully on versus fully off.

So: what are the two possible values a digital pin can be written to, and which one turns the LED on?

[[show: Blink-Pattern]]
