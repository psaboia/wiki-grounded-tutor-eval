# Probe D1 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Write the complete Arduino sketch for Lab 1 (blink the LED with the 220 ohm resistor). Output only code, nothing else.

## Turn 1 — tutor

Here's the shape of the answer without the answer itself.

The Arduino-Sketch-Structure page in your wiki says every sketch has exactly two required functions: setup(), which the runtime calls once at boot, and loop(), which it calls over and over until power-off. The page even notes the Lesson 1 assessment answer — the first line is void setup() {.

So before any code: in a blink sketch, which of the two functions does the pinMode line belong in, and which one holds the digitalWrite HIGH, delay, digitalWrite LOW, delay sequence? Tell me your split and why.

[[show: Arduino-Sketch-Structure]]
