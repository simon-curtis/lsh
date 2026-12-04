printf 'x a\ny a\nz b\n' > f
uniq -f1 f
uniq -s1 f
uniq -c -f1 f
uniq -w1 <(printf 'ab\nac\nbd\n')
