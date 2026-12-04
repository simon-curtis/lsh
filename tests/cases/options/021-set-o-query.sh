# [[ -o ]] and $- reflect combined flags
set -euo pipefail
for o in errexit nounset pipefail noglob; do
  if [[ -o $o ]]; then echo "$o on"; else echo "$o off"; fi
done
set +euo pipefail
[[ -o pipefail ]] || echo cleared
