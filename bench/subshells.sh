# command substitutions and subshells, which bash forks a process for
n=0
for ((i = 0; i < 1000; i++)); do
  v=$(echo "$i")
  (n=$v)
  n=$((n + v))
done
echo "$n"
