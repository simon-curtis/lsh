# external expr compared with shell arithmetic and string ops
for pair in "17 5" "100 7" "-9 4" "0 3"; do
    set -- $pair
    printf '%s: %s %s %s %s\n' "$pair" \
        "$(expr $1 + $2)" "$(expr $1 '*' $2)" "$(expr $1 / $2)" "$(expr $1 % $2)"
    [ "$(expr $1 / $2)" -eq $(($1 / $2)) ] || echo mismatch
done
expr 5 \> 3; echo "status $?"
expr 3 \> 5; echo "status $?"
expr 0; echo "status $?"
expr 1 / 0 2>/dev/null; echo "status $?"
expr length "hello world"
expr substr "hello world" 7 5
expr index "hello" l
expr "release-2.41" : 'release-\([0-9.]*\)'
expr "abc123" : '[a-z]*'
expr "abc" : 'x*'; echo "status $?"
i=0
while [ "$i" -lt 5 ]; do i=$(expr "$i" + 1); done
echo "i=$i"
v=2.41
major=$(expr "$v" : '\([0-9]*\)')
minor=$(expr "$v" : '[0-9]*\.\([0-9]*\)')
echo "$major/$minor"
if expr "$minor" \>= 30 >/dev/null; then echo "new enough"; fi
expr foo = foo; expr foo = bar; echo "status $?"
expr '' \| fallback
expr first \& second
