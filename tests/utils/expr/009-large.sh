# whole numbers of any size
big=99999999999999999999
while IFS= read -r line; do
    echo "> $line"
    eval "$line"
done << 'LIST'
expr $big '*' $big
expr -9223372036854775808 - 1
expr -- -$big / 7
expr -- -$big % 7
expr $big % -7
expr $big / 0 2>&1
expr $big - $big; echo $?
expr 0$big = $big
expr $big '>' 100000000000000000000
expr -$big '<' -1
expr $big '<' a
expr substr abc 2 $big
expr substr abc $big 1
expr substr abc -$big 1
expr $big + a 2>&1
LIST
