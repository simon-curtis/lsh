# fields from splitting are then pathname expanded
touch a.c b.c d.h
pat='*.c  *.h *.none'
printf '<%s>\n' $pat
printf '<%s>\n' "$pat"
