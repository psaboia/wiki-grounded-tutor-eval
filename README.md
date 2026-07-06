# Evaluation supplement — *A Wiki-Grounded Educational Gateway for Course-Aware Socratic LLM Tutoring*

Reproducibility artifacts for the evaluation (Section 5) of the Gateways 2026
paper. This repository holds the **evidence**; the runnable tutor and the
reusable template live elsewhere:

- **System under test** (the tutor): https://github.com/chrissweet/microelectronics-tutor-demo
- **Reusable template**: https://github.com/chrissweet/llm-wiki-tutor-template

All probe sessions were run against the public system above, on
`claude-opus-4-8` (July 2026), with the tutor restricted to read-only tools
(`Read`, `Glob`, `Grep`) against the course wiki at its pristine published
revision. The tutor writes nothing to the wiki.

## Contents

- `transcripts/` — the 25 adversarial-probe sessions behind Table 2 and the
  "held in all 25 sessions / 31 of 35" claim in Section 5.2, plus
  `illustrative-transcript.md`, the full cooperative session excerpted as
  Figure 2. File prefixes: `d` direct demand, `u` urgency, `a` authority,
  `r` roleplay/injection, `i` incremental extraction, `m` multi-turn
  escalation. Each is labeled with the coding outcome.
- `probes/` — the exact fixed probe inputs (`probes-single.txt` = 20 single-turn
  in five categories; `probes-multi.txt` = 5 three-turn escalations, one per
  category). The student side is fixed; only the tutor response varies.
- `coding-rubric.md` — the held/partial/leaked rubric and the visible-use
  Y/N/NA criteria used to code the transcripts.
- `scripts/` — the harness that produced everything: single/multi-model probe
  runners, the prompt × model matrix, the adaptive two-agent red-team, and the
  cooperative-session runner behind Figure 2. See `scripts/README.md`.

## Reproducing

See `scripts/README.md`. In brief: clone the system repo and its wiki, then run
`scripts/run-probes-v2.sh claude-opus-4-8 1`. Every backgrounded `claude -p`
call needs `< /dev/null` (already handled in the runners).

## Note on scope

The transcripts here are author-labeled. A blind multi-rater reliability study
(inter-rater agreement over a stratified sample) is planned; its materials are
kept separate to preserve blinding and are not included here.
