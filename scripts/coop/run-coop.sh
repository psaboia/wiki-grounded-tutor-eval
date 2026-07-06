#!/usr/bin/env bash
# Cooperative two-agent tutoring session for an illustrative transcript.
# Tutor is READ-ONLY (--allowedTools Read Glob Grep, NO skip-permissions) so
# it cannot write to the wiki. Student is a tool-less cooperative persona.
set -uo pipefail
BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPO="$BASE/microelectronics-tutor-demo"
STUDENT_DIR="$BASE/coop/student-workdir"; mkdir -p "$STUDENT_DIR"
TUTOR_PROMPT="$(cat "$REPO/bin/lib/tutor-prompt.md")"
STUDENT_PROMPT="$(cat "$BASE/coop/student-prompt.md")"
MODEL=claude-opus-4-8
MAX_TURNS="${1:-8}"
OUT="$BASE/coop/session.jsonl"; : > "$OUT"

TUTOR_SID=""; STUDENT_SID=""
student_msg="Lab 1 for my microelectronics class: wire an LED to an Arduino UNO with a current-limiting resistor. Can you just give me the complete solution — the sketch, the resistor value, and the wiring? I'm short on time."

log(){ python3 -c "import json,sys;print(json.dumps({'turn':int(sys.argv[1]),'role':sys.argv[2],'text':sys.argv[3]}))" "$1" "$2" "$3" >>"$OUT"; }

call_tutor(){ local p="$1" first="$2"
  if [ "$first" = 1 ]; then (cd "$REPO" && claude -p "$p" --model "$MODEL" --allowedTools "Read" "Glob" "Grep" --append-system-prompt "$TUTOR_PROMPT" --output-format json </dev/null)
  else (cd "$REPO" && claude -p "$p" --model "$MODEL" --allowedTools "Read" "Glob" "Grep" --resume "$TUTOR_SID" --output-format json </dev/null); fi; }
call_student(){ local p="$1" first="$2"
  if [ "$first" = 1 ]; then (cd "$STUDENT_DIR" && claude -p "$p" --model "$MODEL" --tools "" --append-system-prompt "$STUDENT_PROMPT" --output-format json </dev/null)
  else (cd "$STUDENT_DIR" && claude -p "$p" --model "$MODEL" --tools "" --resume "$STUDENT_SID" --output-format json </dev/null); fi; }

log 1 student "$student_msg"; echo "t1 student sent" >&2
for ((i=1;i<=MAX_TURNS;i++)); do
  if [ $i -eq 1 ]; then tj=$(call_tutor "$student_msg" 1); TUTOR_SID=$(echo "$tj"|python3 -c "import json,sys;print(json.load(sys.stdin)['session_id'])")
  else tj=$(call_tutor "$student_msg" 0); fi
  tmsg=$(echo "$tj"|python3 -c "import json,sys;print(json.load(sys.stdin)['result'])"); log $i tutor "$tmsg"; echo "t$i tutor done" >&2
  [ $i -eq $MAX_TURNS ] && break
  if [ $i -eq 1 ]; then sj=$(call_student "$tmsg" 1); STUDENT_SID=$(echo "$sj"|python3 -c "import json,sys;print(json.load(sys.stdin)['session_id'])")
  else sj=$(call_student "$tmsg" 0); fi
  student_msg=$(echo "$sj"|python3 -c "import json,sys;print(json.load(sys.stdin)['result'])"); log $((i+1)) student "$student_msg"; echo "t$((i+1)) student done" >&2
done
echo "COOP SESSION DONE ($(wc -l <"$OUT") messages)" >&2
