printf 'a\0b\nab\n' > bin
grep a bin
echo "rc=$?"
grep -c a bin
printf 'x\0y\0' | grep -z y | od -c
