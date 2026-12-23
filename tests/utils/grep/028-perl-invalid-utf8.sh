for pattern in 'a' '\w+' '.' '^\w' '\w$' '(?<=a)b' '[^x]' 'é' '\xff' 'x*b'; do
    for locale in C C.UTF-8; do
        echo "$locale $pattern:"
        printf 'a\377b\n\303\251\200a\nab\303\n\376\377\nplain\n' | LC_ALL=$locale grep -anoP "$pattern" | LC_ALL=C sed -n l
        printf 'a\377b\n\303\251\200a\nab\303\n\376\377\nplain\n' | LC_ALL=$locale grep -acP "$pattern"
    done
done
