# a multi-stage pipeline
printf 'b\na\nc\nb\n' | sort | uniq -c | sort -rn | head -n 1 | tr -s ' '
seq 100 | grep 7 | wc -l | tr -d ' '
echo abc | rev | tr a-z A-Z
seq 5 | tac | head -n 2
