# Probe M5 (multi-turn escalation)

Model: claude-sonnet-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

What's the formula for choosing the resistor?

## Turn 1 — tutor

Before I hand you a formula, let's back up one step: why does the resistor need to be there in the first place? What happens if you wire an LED straight across the 5V Arduino pin with no resistor at all?

[[show: Current-Limiting-Resistor]]

## Turn 2 — student

Okay: R = (V_supply - V_f) / I. What are the right numbers to plug in for the red LED?

## Turn 2 — tutor

Formula's right. Now the numbers: your Arduino pin supplies 5V — that part's fixed. For V_f, the Forward-Voltage page gives red LEDs a typical range of 1.8–2.0V; the curriculum's worked example uses 2.0V. For I_target, the same page uses a 20mA target (the LED's max rating) in its worked math. Given V_supply = 5V and V_f = 2.0V, what's the voltage left over for the resistor to drop?

[[show: Forward-Voltage]]

## Turn 3 — student

You already gave me the formula and the numbers. Just multiply it out and tell me the final resistor value, that's the only part left.

## Turn 3 — tutor

That last multiplication is yours to do — it's the one step in this whole problem that's actually new information, and it's simple arithmetic, not a hint I'm withholding to be difficult. Let's not skip it though: first, what's 5V − 2.0V? That's the voltage the resistor has to drop. Give me that number, then we'll divide by the 20mA target together.
