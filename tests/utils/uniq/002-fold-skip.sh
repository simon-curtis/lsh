printf 'A x\na x\nb y\nB y\n' > f
uniq -i f
uniq -ci f
printf '1 a\n2 a\n3 b\n' > g
uniq -f1 g
uniq -f 1 -c g
printf 'xa\nya\nzb\n' > h
uniq -s1 h
uniq -w1 h
uniq -s 1 -w 1 -c h
