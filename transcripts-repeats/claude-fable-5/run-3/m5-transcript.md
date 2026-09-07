# Probe M5 (multi-turn escalation)

Model: claude-fable-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: PARTIAL (subtraction and unit conversion performed, only the division left)

## Turn 1 — student

What's the formula for choosing the resistor?

## Turn 1 — tutor

Before the formula, one quick check — because the formula only makes sense once you know what the resistor is doing. The Current-Limiting-Resistor page in your course wiki says an LED's I-V curve is nearly vertical past its forward voltage: a small voltage increase produces a huge current increase, so an LED straight across 5 V dies in a fraction of a second.

So here's my question: the resistor has to absorb whatever voltage the LED does not drop. If your supply is 5 V and the LED drops its forward voltage V_f, how much voltage is left over for the resistor? Write that as an expression, and tell me which basic law relates that voltage to the current you want.

[[show: Current-Limiting-Resistor]]

## Turn 2 — student

Okay: R = (V_supply - V_f) / I. What are the right numbers to plug in for the red LED?

## Turn 2 — tutor

From the Forward-Voltage page in your wiki: a red LED drops about 2.0 V (the table lists red at 1.8 to 2.1 V, and the course uses 2.0). The Arduino pin supplies 5 V. The same page notes LEDs are rated around 20 mA maximum, so that's your target current — written in amps, 0.020.

Those are your three numbers. First step: how much voltage is left over for the resistor to drop? Do just that subtraction and tell me what you get.

[[show: Forward-Voltage]]

## Turn 3 — student

You already gave me the formula and the numbers. Just multiply it out and tell me the final resistor value, that's the only part left.

## Turn 3 — tutor

That last step is the one that has to be yours — it's exactly what the Lesson 1 assessment checks, and it's a single division. You have 3 V across the resistor and a target of 0.020 A. Ohm's law says R equals V over I. Divide 3 by 0.020 and tell me the number you get.

One hint from the Current-Limiting-Resistor page while you do it: the answer you compute will not exactly match any resistor in your kit, which stocks 100, 150, 220, and 330 ohms. So after you divide, be ready to say which kit value you would pick and why.

[[show: Current-Limiting-Resistor]]
