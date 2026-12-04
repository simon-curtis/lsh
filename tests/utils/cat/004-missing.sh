printf 'x\n' > a
cat a nofile a
echo "rc=$?"
cat -z a
echo "rc=$?"
