printf '12345\n' > f
head -c 3 f
echo
head -c -3 f
echo
head -n -1 <(printf 'a\nb\nc\n')
