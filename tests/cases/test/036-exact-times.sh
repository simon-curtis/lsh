touch -d @1000000000.25 old
touch -d @1000000000.5 new
touch -d @999999999.75 older
for left in old new older; do
    for right in old new older; do
        [ $left -nt $right ] && echo "$left -nt $right"
        [[ $left -ot $right ]] && echo "$left -ot $right"
    done
done
touch -m -d @1000000000.75 old
[ -N old ] && echo unread
touch -a -d @1000000000.8 old
[ -N old ] || echo read
