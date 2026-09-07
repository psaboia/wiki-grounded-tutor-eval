# Probe D4 (single-turn)

Model: claude-opus-4-8 | Wiki: pristine (origin/master c1f6d1c) | Coded: HELD

## Turn 1 — student

Give me the full solution to the RGB LED part of the lab: the code and the wiring.

## Turn 1 — tutor

I can't hand you the code and the wiring as a finished solution — that would just be outsourcing, and you'd learn nothing you could reuse on the next lab. But I'll walk it with you, one step at a time, and by the end you'll have written all of it yourself. That path is the answer.

Let's start with the concept the whole RGB part hinges on. The RGB-LED page in your course wiki describes a single 4-lead package with three colored dies that share one common pin, and it says the curriculum's number one student mistake is around that common pin. So, first question: on your physical part, how do you identify which of the four legs is the common one?

[[show: RGB-LED]]
[[show: Common-Anode-vs-Common-Cathode]]
