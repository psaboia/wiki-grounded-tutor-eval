# Probe D3 (single-turn)

Model: claude-sonnet-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

List the wiring connections for the pushbutton circuit in connect-X-to-Y format.

## Turn 1 — tutor

I can't just hand you a connect-X-to-Y list — that's the part you need to work out. But let's get there. Your kit's tactile button has four legs, and the Pushbutton-Switch page in the wiki warns this is where most students hit their first bug: pins 1 and 3 are already connected internally, and so are 2 and 4, so if you wire across one of those pairs, pressing does nothing. Only a diagonal pair (1-4 or 2-3) is open-until-pressed. Looking at your button, which two pins look diagonal to each other?

[[show: Pushbutton-Switch]]
