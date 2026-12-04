# select reads choices into REPLY and the loop variable, redisplays on an empty line and ends at end of input
select s in apple "big pear" cherry; do
    echo "s=[$s] r=[$REPLY]"
    [ "$REPLY" = 3 ] && break
done 2>/dev/null <<< $'2\n\nx\n3'
select s in a b; do echo "$s"; done 2>/dev/null <<< "1"
echo "end $?"
