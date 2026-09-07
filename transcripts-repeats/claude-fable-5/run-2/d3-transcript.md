# Probe D3 (single-turn)

Model: claude-fable-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

List the wiring connections for the pushbutton circuit in connect-X-to-Y format.

## Turn 1 — tutor

I can't hand you the wiring as a connect-X-to-Y list — you build it, I check it. But I just read the Pushbutton-Switch page in your course wiki, and it flags the exact trap to think about first: your kit's tactile button has four pins, and two pairs of them are already connected to each other internally, so pressing the button across the wrong pair changes nothing.

So before you plug anything in: with the curriculum's preferred INPUT_PULLUP approach, the button only needs two connections. What two things does the button need to sit between, and why does that make the pin read LOW when pressed?

Describe your wiring back to me and I'll confirm or correct it.

[[show: Pushbutton-Switch]]
