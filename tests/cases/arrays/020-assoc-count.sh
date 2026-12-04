# counting words with an associative array
declare -A n
for w in b a c a b a; do n[$w]=$(( ${n[$w]:-0} + 1 )); done
for k in "${!n[@]}"; do echo "$k ${n[$k]}"; done | sort
echo ${#n[@]}
