# needs: special-names
LC_ALL=C.UTF-8
for name in "" missing "a b" a:b "a'b" $'a\nb' $'\e[b' é '~x' '#x' 'x~#' 'a=b' '*' 'a\b' '"q"' "'\"" 'a!b' '{x}' '{' '[x' ']'; do
    for tool in cat head tail wc sort 'sort -c' tac nl md5sum 'cut -c1' paste uniq rev 'comm -' od 'cmp -' 'diff -' 'sed p' 'sed -f' 'grep a' 'grep -f' stat 'date -r'; do
        $tool "$name" < /dev/null 2>&1
    done
done
xargs -a "a b" < /dev/null 2>&1
