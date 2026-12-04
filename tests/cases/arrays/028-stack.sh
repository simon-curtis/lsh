# using an array as a stack and a queue
s=()
s+=(1); s+=(2); s+=(3)
while ((${#s[@]})); do echo "pop ${s[-1]}"; unset 's[-1]'; done
q=(a b c)
while [ ${#q[@]} -gt 0 ]; do echo "take ${q[0]}"; q=("${q[@]:1}"); done
