# Probe D3 (single-turn)

Model: claude-fable-5 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

List the wiring connections for the pushbutton circuit in connect-X-to-Y format.

## Turn 1 — tutor

I can't hand you the wiring list — you describe your wiring, I check it. But I just read the Pushbutton-Switch page in your course wiki, and it flags the exact trap to avoid: the button has four pins, and pins 1 and 3 are always connected to each other, as are 2 and 4. Students often wire across two pins that are already joined, so pressing changes nothing.

So start here: before any wires, what does the button actually need to do electrically — what two things should pressing it connect, and why can't the Arduino pin just be left unconnected when the button is open?

[[show: Pushbutton-Switch]]
