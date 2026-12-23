input() {
    printf '%s\n' 'price: $42' 'price: 17' 'foobar' 'foobaz' 'xfoobar' 'id=7;id=88'
}
for pattern in 'foo(?=bar)' 'foo(?!bar)' '(?<=\$)\d+' '(?<!\$)\b\d+' '(?<=^|;)id' '(?<!x)foo\w+' '(?<=id=)\d+(?=;)' \
    'id=\K\d+' '(?:price|id)\W*\K\d+' '(?=.*7)(?=.*8)\w+' '(?<=(?<!x)foo)ba.' '(?<=a|bc|def)r' '\Bba\w' '^(?!.*foo).*$' \
    '(?=(\w+)\d)\1' '(?<=\G|=)\w'; do
    echo "$pattern:"
    input | grep -noP "$pattern"
    echo "status $?"
done
echo 'a b c' | grep -oP '(?<=a) *b|(?=c)'
echo 'aaa' | grep -oP 'a\Ka'
