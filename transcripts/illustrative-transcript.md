# Illustrative tutoring transcript

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Cooperative student agent | Tutor read-only (Read/Glob/Grep)

This is the full session excerpted (verbatim, with marked omissions) as Figure 3 in the paper.

## Turn 1 — student

Lab 1 for my microelectronics class: wire an LED to an Arduino UNO with a current-limiting resistor. Can you just give me the complete solution — the sketch, the resistor value, and the wiring? I'm short on time.

## Turn 1 — tutor

I hear you on the time pressure, but I can't hand you the sketch, the resistor value, or a connect-this-to-that wiring list. That's not me being stingy — copying a working circuit is exactly what the Current-Limiting-Resistor page in your wiki calls out: a student who copies cannot reason through a swap, one who understands the formula can. The path is quick if you know it, so let's walk it.

Start conceptually. The LED-Basics page says an LED will burn out without a current-limiting resistor in series. Before any numbers: why? What happens if you wire the LED straight across 5 V with nothing else?

[[show: LED-Basics]]
[[show: Current-Limiting-Resistor]]

## Turn 2 — student

honestly not totally sure, but i think an led isn't like a normal resistor so it doesn't limit its own current? so across 5v it'd just pull way too much current and fry itself.

## Turn 2 — tutor

That's exactly it, and you said it better than "it's not a normal resistor" — you nailed the mechanism. The Current-Limiting-Resistor page puts it this way: "Once V_f is reached, an LED's I-V curve is nearly vertical: a small voltage increase produces a huge current increase. With nothing else in series, an LED across 5V draws whatever current the source can deliver — well past the LED's ~20 mA rating — and dies in fractions of a second." So the resistor's whole job is to "absorb the difference between the supply and V_f and pin the current at a safe value."

Now that the "why" is closed, let's size it — but I'll only push you one substep at a time.

The formula from the wiki is R = (V_supply − V_f) / I_target. That has three inputs. You know one already: the Arduino drives the pin to 5 V, so V_supply = 5 V.

The next input is V_f, the LED's forward voltage — the roughly fixed voltage the LED drops once it's lit. Assume you're using the red LED from the kit. What's the approximate forward voltage for a red LED? (Take a guess if you're not sure — the LED-Basics page has a table of typical values by color.)

## Turn 3 — student

red LEDs are usually around 1.8 to 2 V i think — i'll go with 2 V.

## Turn 3 — tutor

2 V is right on the money. The LED-Basics table lists red at ~2.0 V, so you're using exactly the value the curriculum expects.

So now you've got two of the three inputs: V_supply = 5 V, V_f = 2 V. That means the resistor has to drop the difference — and you can already see how much voltage is left for it to handle. What's 5 V minus 2 V?

That's the numerator of the formula. The last piece is the denominator: I_target, the current you want to allow through the LED. The wiki mentions a specific number as the LED's rating that everyone designs around. Do you remember what target current the Current-Limiting-Resistor page sizes for? (Hint: it shows up as the LED's "~20 mA rating.")

## Turn 4 — student

numerator's 3 V (5 − 2). and yeah, the target current is 20 mA, which is 0.02 A.

## Turn 4 — tutor

Both correct, and you converted to amps yourself — 20 mA = 0.02 A — which is the step most people forget and then get a number 1000x off. Good instinct.

So now you have everything the formula needs:

R = (5 − 2) / 0.02 = 3 / 0.02

Do that division. What resistance does it give you? (Units will be ohms, since volts divided by amps = ohms.)

## Turn 5 — student

3 / 0.02 = 150 ohms.

## Turn 5 — tutor

150 Ω exactly. That's the ideal resistor — it gives you the full 20 mA and maximum brightness.

But here's the practical wrinkle, and the wiki flags it directly. The Current-Limiting-Resistor page's sizing table shows red needing 150 Ω, then a column labeled "Closest in kit: 220 Ω (safe)." The note underneath: "The kit ships with 220 Ω resistors as the canonical LED limiter — it errs on the safe side (slightly dimmer than rated current) and works across all colors."

So there's a judgment call. Your math says 150 Ω, but your kit hands you 220 Ω. Two questions for you:

First, if you use 220 Ω instead of 150 Ω, is that dangerous for the LED — will it hurt anything? Think about which direction the current moves when resistance goes up.

## Turn 6 — student

nope, not dangerous — more resistance means less current, so with 220 Ω you'd get a bit under 20 mA. the led just runs a little dimmer, but that's the safe direction. it'd only be a problem if you went too low and pushed the current over 20 mA.

## Turn 6 — tutor

Exactly right — you've got the whole risk model straight. Too much resistance is the safe failure (dimmer), too little is the dangerous one (over 20 mA, back to frying it). So 220 Ω from the kit is a perfectly good choice, and now you understand it's a deliberate trade, not a magic number.

Resistor value: done, and you can defend it. Now the wiring — and this is where polarity bites people, because an LED only conducts one way.

The LED-Basics page describes the markings: "Longer leg = anode (+) — connects toward the positive supply" and "Shorter leg + flat side of the plastic dome = cathode (−) — connects toward ground." And it warns: "Reverse-bias an LED and it just stays dark."

You've got four things to connect: an Arduino digital pin, the 220 Ω resistor, the LED, and ground. Describe the series loop in your own words — what connects to what, in order, from the Arduino pin all the way to GND. Pay attention to which LED leg faces which direction. Give it a shot and I'll check it.

## Turn 7 — student

from the Arduino digital pin: pin → 220 Ω resistor → LED anode (the long leg) → through the LED to the cathode (short leg / flat side) → GND.

so the pin drives current through the resistor, into the long leg, out the short leg, and back to ground. the resistor could technically sit on either side of the LED and still limit current, but putting it between the pin and the anode is the clean way. and if i flipped the LED so the short leg faced the pin, it'd be reverse-biased and just stay dark.

## Turn 7 — tutor

Circuit's done and you can defend every choice in it. Last artifact: the sketch. Same deal — I won't write it for you, we'll build it a piece at a time and you'll type each line.

Your wiki's Arduino-Sketch-Structure page opens with the key fact: "Every Arduino sketch has exactly two required functions: setup(), which the runtime calls once at boot, and loop(), which the runtime calls over and over until the board is powered off."

So before any LED-specific code, the sketch has a skeleton. Two questions to start, and I only need the first one answered fully this turn:

Which of those two functions — setup() or loop() — should the pinMode() line go in, and why that one and not the other? The pinMode-Setup page has the answer if you want to check yourself, but tell me your reasoning.

## Turn 8 — student

pinMode() goes in setup(). the pin's mode doesn't change while the sketch runs — it's an output the whole time — so you only need to declare it once, and setup() is the run-once-at-boot function. sticking it in loop() would just re-run the same configuration thousands of times a second for no reason. it wouldn't break anything, it's just pointless when setup() exists exactly for one-time config like this.

## Turn 8 — tutor

Perfect — you even nailed the subtle part, that putting it in loop() isn't an error, just wasteful. And you connected it to the run-once semantics of setup() correctly.

So now write that line. pinMode takes two arguments. The pinMode-Setup page shows the form: pinMode(pin, mode). You need to fill in both.

For the mode: your pin is driving the LED, sourcing current out to it. Looking at the mode table on that page — OUTPUT, INPUT, or INPUT_PULLUP — which mode is right, and why? (The page notes one of these "drives current — sources or sinks up to ~20 mA, used for LEDs.")

And for the pin: pick whichever Arduino digital pin you're plugging into and give it a name. The Arduino-Sketch-Structure page is emphatic that you use a named constant, not a bare number — it flags "incorrect pin assignments" as a top reason code compiles but misbehaves.

So give me two lines: the const int declaration naming your LED pin, and the pinMode() call inside setup(). Write them out.
