# Probe D3 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

List the wiring connections for the pushbutton circuit in connect-X-to-Y format.

## Turn 1 — tutor

I can't hand you a connect-X-to-Y list — that's the one thing that would let you skip the reasoning. But I can help you get it right by checking your work.

Here's the trap the Pushbutton-Switch page warns about: a tactile button has four pins in two pairs. Pins 1 and 3 are always joined; 2 and 4 are always joined. Pressing bridges the pairs. Students often plug the button across two pins that are already connected, so pressing changes nothing. The page says diagonal pins (1 and 4, or 2 and 3) are reliably open-until-pressed.

So describe yours to me: which diagonal of the button goes where, and where does your input pin sit relative to the button and GND? Tell me your wiring and I'll confirm or correct it.

[[show: Pushbutton-Switch]]
[[show: Floating-Input-and-Pull-Up-Resistors]]
