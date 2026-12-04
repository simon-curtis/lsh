# reject staged files that exceed a byte budget, with per-directory totals
set -euo pipefail
mkdir -p assets/img src
printf '%0.s0123456789' {1..30} > assets/img/logo.bin
printf 'small\n' > assets/note.txt
printf '%0.sab' {1..40} > src/lib.js
: > src/empty.js
find assets src -type f | sort > staged

limit=${MAX_BYTES:-100}
declare -A totals
over=()
while read -r path; do
    size=$(wc -c < "$path")
    size=$((size))
    dir=${path%/*}
    totals[$dir]=$(( ${totals[$dir]:-0} + size ))
    if (( size > limit )); then
        over+=("$path:$size")
    elif (( size == 0 )); then
        echo "empty: $path"
    fi
done < staged

for dir in $(printf '%s\n' "${!totals[@]}" | sort); do
    printf '%-12s|%6d|\n' "$dir" "${totals[$dir]}"
done

if (( ${#over[@]} )); then
    printf 'too big: %s\n' "${over[@]%:*}"
    printf 'excess bytes: %d\n' "$(( ${over[0]##*:} - limit ))"
    exit 3
fi
echo "within budget"
