printf 'a,b\0c,d\0' | cut -z -d, -f2 | tr '\0' '\n'
printf 'a\tb\tc\n' | cut -f2-
printf 'a\tb\tc\n' | cut -f1,3 --output-delimiter=,
