#!/usr/bin/env bash
# Usage: benchmarks/ptbr/run.sh /path/to/ggml-model.bin [lang]   (lang: auto|pt, default pt)
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
MODEL="$1"; LANG_ARG="${2:-pt}"
CLI="${SUSSURRO_WHISPER_CLI:-$DIR/../../dist/Sussurro.app/Contents/MacOS/whisper-cli}"
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
printf 'id\tsec\twer\thypothesis\n'
while IFS=$'\t' read -r id voice text; do
  say -v "$voice" -o "$WORK/$id.aiff" "$text"
  afconvert -f WAVE -d LEI16@16000 -c 1 "$WORK/$id.aiff" "$WORK/$id.wav"
  lang="$LANG_ARG"; [[ "$id" == en* && "$lang" == pt ]] && lang=en
  start=$(python3 -c 'import time;print(time.time())')
  hyp=$("$CLI" -m "$MODEL" -l "$lang" -nt -np -f "$WORK/$id.wav" 2>/dev/null | tr '\n' ' ' | sed 's/^ *//;s/ *$//')
  sec=$(python3 -c "import time;print('%.2f'%(time.time()-$start))")
  printf '%s\t%s\t%s\t%s\n' "$id" "$sec" "$(python3 -I "$DIR/wer.py" "$text" "$hyp")" "$hyp"
done < "$DIR/set.tsv"
