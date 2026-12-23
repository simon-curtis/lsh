seq 9 > n
t() { echo "== $*"; { "$@" ; echo -; cat; } < n | tr '\n' ' '; echo; }
t sed 1q; t sed -n 2q; t sed 3Q; t sed -n '1{N;q}'; t sed '2{n;q}'; t sed -u 2q; t sed '$d'; t sed -n '2{p;q}' - ; t sed 1q n -; t sed 1q - n; t sed '1{r n
q}'
t grep -m1 2; t grep -m2 .; t grep -q 3; t grep -l 2; t grep -m1 -A1 2; t awk 'NR==2{exit}'; t head -n2; t head -c3; t tail -n1; t grep -L 2; t grep -m1 -c 2; t grep -m0 2
t sort -c; t uniq -c ; t cut -c1; t tac; t read x; t wc -l; t head -n -8; t head -qn1 - n; t grep -m1 9; t sed 9q; t od -N2 -c; t dd bs=2 count=1 status=none; t nl; t cksum
printf 'a\nb' > n; t sed 1q; t sed 2q; printf 'a\0b\0c\0' > n; t sed -z 1q; t head -zn1
