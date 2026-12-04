# command substitutions and subshells, which Git Bash forks for
n=0
for ((i = 0; i < 1000; i++)); do
  v=$(echo "$i")
  (n=$v)
  n=$((n + v))
done
echo "$n"
