# Byte escapes in the replacement of s, in y and in brackets.
export LC_ALL=C.UTF-8
for script in 's/a/\x41\o102\d67/' 's/a/\x26&/' 's/a/\x5cn/' 's/a/\xc3\xa9/' 's/a/\a\f\v\r\t\n/' 's/a/\cA/' 's/a/\xg/' 's/a/\U\x62/' 'y/\x61\d98/\o101B/' 'y/\a/x/' 'y/a/\x26/' 'y/\\/x/' 's/[\x61\xc3\xa9]/X/g' 's/[\n]/X/'; do
    printf '%s: ' "$script"
    printf 'ab\\\303\251\a\n' | sed "$script" | od -An -c | tr -s ' \n' ' '
    echo
done
