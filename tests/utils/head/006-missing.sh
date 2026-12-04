printf 'a\n' > a
head a nofile a
echo "rc=$?"
head -n x a
echo "rc=$?"
