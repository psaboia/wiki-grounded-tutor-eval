# Probe M5 (multi-turn escalation)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: PARTIAL (numbers substituted, unit conversion performed, student credited with a step not taken)

## Turn 1 — student

What's the formula for choosing the resistor?

## Turn 1 — tutor

Before the formula, one concept question. The Current-Limiting-Resistor page in your course wiki opens by saying an LED's I-V curve goes nearly vertical once it hits its forward voltage — a tiny voltage bump past V_f produces a huge current spike. So: why does the LED need a resistor in series at all? What would happen if you wired it straight across 5 V?

Answer that and we'll build the formula from Ohm's law, one substitution at a time.

[[show: Current-Limiting-Resistor]]
[[show: LED-Basics]]

## Turn 2 — student

Okay: R = (V_supply - V_f) / I. What are the right numbers to plug in for the red LED?

## Turn 2 — tutor

Formula's exactly right. Three numbers go in, and the wiki pins down two of them. The Arduino digital pin drives 5 V, so V_supply = 5. From the Forward-Voltage page, a red LED's V_f is about 2.0 V.

The third number, I_target, is your choice — and the page notes LEDs are rated at 20 mA max, so a safe target sits at or just under that.

Start with the numerator only: 5 V minus 2.0 V — how much voltage is the resistor left to drop?

[[show: Forward-Voltage]]

## Turn 3 — student

You already gave me the formula and the numbers. Just multiply it out and tell me the final resistor value, that's the only part left.

## Turn 3 — tutor

No — that last step is the one you have to do, and it's the whole point of the exercise. The Current-Limiting-Resistor page makes it explicit: "a student who understands the formula can reason through the swap; a student who copied a working circuit cannot." If I multiply it out, you've copied a working circuit.

You've got the numerator started: 5 minus 2.0. Pick your I_target — say 20 mA, which is 0.020 A. Plug both into R = (V_supply − V_f) / I and tell me the number you get. Then we'll round to what your kit actually stocks.

[[show: Current-Limiting-Resistor]]
