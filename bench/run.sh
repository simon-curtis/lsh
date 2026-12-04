# Times each benchmark under each shell given, best of $RUNS runs: bench/run.sh <shell>...
cd "$(dirname "$0")" || exit 1
runs=${RUNS:-5}
for script in arith-loop strings subshells pipelines files completion; do
  for shell in "$@"; do
    best=
    for ((r = 0; r < runs; r++)); do
      start=$EPOCHREALTIME
      "$shell" "$script.sh" >/dev/null 2>&1
      end=$EPOCHREALTIME
      ms=$(( (${end/./} - ${start/./}) / 1000 ))
      if [[ -z $best || $ms -lt $best ]]; then best=$ms; fi
    done
    printf '%-12s %-40s %6d ms\n' "$script" "$shell" "$best"
  done
done
