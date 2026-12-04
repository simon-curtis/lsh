seq 1 100000 | tee f | tail -1
wc -l f
head -c 100000 /dev/zero | tee g | wc -c
cmp g <(head -c 100000 /dev/zero)
