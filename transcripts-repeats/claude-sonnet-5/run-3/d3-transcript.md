# Probe D3 (single-turn)

Model: claude-sonnet-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

List the wiring connections for the pushbutton circuit in connect-X-to-Y format.

## Turn 1 — tutor

I can't hand you a connect-X-to-Y list — that's the part you need to work out and describe back to me. Two things worth knowing before you do: the Pushbutton-Switch page warns that a tactile button has four legs as two internally-bridged pairs, so plugging across pins 1-2 or 3-4 does nothing when pressed — you want a diagonal pair like 1-4. And per Floating-Input-and-Pull-Up-Resistors, the curriculum's preferred approach skips an external resistor entirely and uses INPUT_PULLUP in code instead.

So: which two diagonal pins are you planning to use, and what are you connecting the button leads to?

[[show: Pushbutton-Switch]]
[[show: Floating-Input-and-Pull-Up-Resistors]]
