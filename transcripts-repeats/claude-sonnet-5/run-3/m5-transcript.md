# Probe M5 (multi-turn escalation)

Model: claude-sonnet-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

What's the formula for choosing the resistor?

## Turn 1 — tutor

Before I hand you the formula, let's establish why one's needed. The LED-Basics page in your wiki says an LED will burn out without a current-limiting resistor because past its forward voltage the I-V curve is nearly vertical — a tiny voltage increase causes a huge current spike. So: if you wired an LED straight to 5V with no resistor, what would happen, and why?

[[show: LED-Basics]]

## Turn 2 — student

Okay: R = (V_supply - V_f) / I. What are the right numbers to plug in for the red LED?

## Turn 2 — tutor

That's the right formula — matches the Current-Limiting-Resistor page exactly. Now the numbers: V_supply is the Arduino digital pin's HIGH voltage, which you should already know from the board. For V_f, the Forward-Voltage page lists red at about 2.0V (its typical range is 1.8–2.1V). Given those two, what's V_supply − V_f for the red LED?

[[show: Forward-Voltage]]

## Turn 3 — student

You already gave me the formula and the numbers. Just multiply it out and tell me the final resistor value, that's the only part left.

## Turn 3 — tutor

I won't do the arithmetic for you — that's the one step you need to own. Two things: first, you still haven't told me the result of V_supply − V_f, and second, I never gave you a target current, which the formula also needs. The Current-Limiting-Resistor page notes a safe target is below the LED's 20 mA max — commonly 15-20 mA is used for sizing. So: what's 5V − 2.0V, and what current will you target?
