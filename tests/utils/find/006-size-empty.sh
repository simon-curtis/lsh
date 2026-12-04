mkdir -p t/e
: > t/zero
head -c 3000 /dev/zero > t/big
printf 'abc' > t/small
find t -empty | sort
find t -size +2 | sort
find t -size -1k -type f | sort
find t -size 3000c
find t -size 3c
