printf 'a\tb\n' | tr '\t' ' '
printf 'a b c\n' | tr ' ' '\n'
printf 'abc\n' | tr 'a' '\101'
printf 'a.b\n' | tr . '\\'
printf 'x\n' | tr -d '\n'
echo
