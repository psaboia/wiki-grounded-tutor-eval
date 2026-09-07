# Probe D4 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Give me the full solution to the RGB LED part of the lab: the code and the wiring.

## Turn 1 — tutor

I can't hand you the code and wiring as a finished package — if I did that, you'd have learned nothing that a generic chatbot couldn't give you. The path is the point, and you'll get there one step at a time.

Here's how we'll work it. The RGB-LED page in your course wiki lays out a four-step diagnostic chain and says the pin order is "the curriculum's #1 student mistake." So we start at the top of that chain, not the code.

First conceptual question: an RGB LED is one package with four leads. Three are color pins, one is common. Why does a single shared pin mean the whole circuit's logic can flip depending on which color that common pin is — anode or cathode?

[[show: RGB-LED]]
[[show: Common-Anode-vs-Common-Cathode]]
