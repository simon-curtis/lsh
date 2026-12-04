# -F and FS as a single character, a regex, a tab and a string set in BEGIN
printf 'a,b,,c\n1,2,3,4\n' > f
awk -F, '{print NF, $3, $4}' f
awk -F',' '{print $2}' f
awk 'BEGIN{FS=","} {print $1 ":" $4}' f
printf 'a1b22c333d\n' | awk -F'[0-9]+' '{print NF, $1, $2, $3, $4}'
printf 'x\ty z\tw\n' | awk -F'\t' '{print $2}'
printf 'x\ty z\tw\n' | awk -Ft '{print $3}'
printf 'a|b|c\n' | awk -F'|' '{print $2}'
printf 'a.b.c\n' | awk -F. '{print $3}'
printf 'aXXbXc\n' | awk -FXX '{print $2}'
printf 'one  two\n' | awk -F' ' '{print $2}'
printf 'abc\n' | awk -v FS= '{print NF, $2}'
printf 'a:b c:d\n' | awk '{FS=":"; print $1} END{}'
printf 'a:b\nc:d\n' | awk '{FS=":"; print $1}'
