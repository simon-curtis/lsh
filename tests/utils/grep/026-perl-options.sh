input() {
    printf '%s\n' 'cat' 'concat' 'cat cat' 'dog' '' 'Cat' 'cat_x cat'
}
for options in '' -o -c -v -vc -i -io -w -wo -x -xi -n -no -b -bo -m1 -l -L -q -h -H -vo -s -on -ow -A1 -zo -zc; do
    for pattern in 'cat' '(?<!\w)cat' 'c.t(?= |$)' '^' '$' 'x*' '^$'; do
        echo "[$options] $pattern:"
        input | grep $options -P "$pattern" | tr '\0' '~'
        echo "status ${PIPESTATUS[1]}"
    done
done
echo 'foobar foo' | grep -oxP 'foo|foobar foo'
echo 'foobar foo' | grep -owP 'foo|foobar'
echo 'foobar foo' | grep -owP 'foobar|foo(?=b)'
printf 'a\nb\0c\nd\0' | grep -zoP 'a\nb|^d' | tr '\0' '~'
printf 'a\nb\0c\nd\0' | grep -zoP '(?m)^\w$' | tr '\0' '~'
printf 'one\ntwo\n' | grep -P 'one' -
printf 'a\r\n' | grep -cP 'a$'
