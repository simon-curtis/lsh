printf 'abc' | rev
echo
head -c 70000 /dev/zero | tr '\0' 'a' | rev | wc -c
printf 'a\tb\n' | rev | od -c
rev nofile
echo "rc=$?"
