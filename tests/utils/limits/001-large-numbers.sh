# counts and numbers at and past 64 bits
N=9223372036854775807 B=99999999999999999999
echo abc > f; echo abd > g
while IFS= read -r line; do
    echo "> $line"
    eval "$line" 2>&1 | sed 's/^.*: line [0-9]*: //'
done << 'LIST'
head -n $B <<<a
tail -n +$B <<<a
tail -c $B <<<a
head -c ${N}K <<<a
seq $N $N
seq 9223372036854775806 $N
seq -9223372036854775807 -1 -9223372036854775808
seq 9007199254740993 9007199254740994
seq $B 100000000000000000001
expr $N + 1
expr $N '*' 2
expr -9223372036854775808 / -1
expr -9223372036854775808 % -1
expr $B + 1
expr $B '<' 100000000000000000000
expr substr abc 1 $B
expr $B : '9*'
expr abc + 1
nl -i $N -v $N <<<$'a\nb'
uniq -f $B <<<a
uniq -s $B <<<a
sed -n 1,+${B}p <<<a
sed ${B}q <<<a
sed s/a/b/$B <<<a
cmp -n $B f f
cmp -i $B f f
tr a "[b*$N]" <<<a
diff -U $N f g | tail -n +3
awk 'BEGIN{print mktime("9223372036854775807 1 1 0 0 0")}'
touch -d "$N days" f 2> /dev/null; echo $?
date -d @$N > /dev/null 2>&1; echo $?
printf "a\nb\n" | sort -R | wc -l
timeout 0.1 "$BASH" -c "sleep inf"; echo $?
LIST
