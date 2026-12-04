# commands in a loop body share the loop's input
printf '1\n2\n3\n4\n' > f
while read -r a; do read -r b; echo "$a$b"; done < f
{ head -n 0; read -r x; cat; } < f
for i in 1 2; do read -r x; echo "$x"; done < f
