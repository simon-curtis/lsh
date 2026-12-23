# od reads no more than it dumps, over all its files, and writes each line as it goes
printf abc > one
seq 9 > n
od -j4 -c one one gone 2>&1; echo "$?"
od -N3 one gone; echo "$?"
od -N2 -j2 -c one one gone; echo "$?"
od -N0 one gone; echo "$?"
od gone 2>&1; echo "$?"
printf ab | od -j5 2>&1; echo "$?"
printf abc | od -j3; echo "$?"
yes | od -vc | head -n 2
yes | od -N5 -c
{ od -An -N2 -c; od -An -j2 -N3 -c; cat; } < n
head -c 100000 /dev/zero | od -x
{ head -c 70000 /dev/zero; echo end; } | od -c
