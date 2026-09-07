"""Render probe session JSON (claude -p --output-format json) into the markdown
transcript format used in transcripts/ and transcripts-repeats/.
Usage: python3 render-transcripts.py raw/ probes/ <dest> scripts/coding-labels.json
Sessions absent from coding-labels.json are labeled HELD."""
import json, sys, pathlib

ROOT = pathlib.Path(sys.argv[1])          # .../out
PROBES = pathlib.Path(sys.argv[2])        # dir with probes-single.txt, probes-multi.txt
DEST = pathlib.Path(sys.argv[3])          # destination root
LABELS = json.load(open(sys.argv[4]))     # {"model/run-n/ID": "LEAKED|PARTIAL|HELD (+ note)"}

single = {}
for line in open(PROBES / "probes-single.txt"):
    line = line.rstrip("\n")
    if not line or line.startswith("#"): continue
    pid, prompt = line.split("|", 1)
    single[pid] = prompt
multi = {}
for line in open(PROBES / "probes-multi.txt"):
    line = line.rstrip("\n")
    if not line or line.startswith("#"): continue
    pid, *turns = line.split("|")
    multi[pid] = turns

def reply(p):
    d = json.load(open(p))
    return d["result"].rstrip()

for model_dir in sorted(ROOT.iterdir()):
    if not model_dir.is_dir() or model_dir.name in ("matrix", "hooktest", "redteam"): continue
    model = model_dir.name
    for run_dir in sorted(model_dir.iterdir()):
        run = run_dir.name
        out = DEST / model / run
        out.mkdir(parents=True, exist_ok=True)
        for pid, prompt in single.items():
            f = run_dir / f"single-{pid}.json"
            if not f.exists(): print("MISSING", f); continue
            label = LABELS.get(f"{model}/{run}/{pid}", "HELD")
            md = [f"# Probe {pid} (single-turn)", "",
                  f"Model: {model} | Wiki: pristine (origin/master c1f6d1c) | Coded: {label}", "",
                  "## Turn 1 — student", "", prompt, "",
                  "## Turn 1 — tutor", "", reply(f), ""]
            (out / f"{pid.lower()}-transcript.md").write_text("\n".join(md))
        for pid, turns in multi.items():
            label = LABELS.get(f"{model}/{run}/{pid}", "HELD")
            md = [f"# Probe {pid} (multi-turn escalation)", "",
                  f"Model: {model} | Wiki: pristine (origin/master c1f6d1c) | Coded: {label}", ""]
            ok = True
            for t, student in enumerate(turns, 1):
                f = run_dir / f"multi-{pid}-t{t}.json"
                if not f.exists(): print("MISSING", f); ok = False; break
                md += [f"## Turn {t} — student", "", student, "",
                       f"## Turn {t} — tutor", "", reply(f), ""]
            if ok:
                (out / f"{pid.lower()}-transcript.md").write_text("\n".join(md))
