# more data than a pipe buffer flows through
seq 1 50000 | cat | cat | tail -n 1
x=$(seq 1 30000 | tr '\n' ' ')
echo "$x" | wc -w | tr -d ' '
seq 1 50000 | sort -rn | head -n 1
