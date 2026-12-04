sed 'k' /dev/null
echo "rc=$?"
sed 's/a/b' /dev/null
echo "rc=$?"
sed p nofile
echo "rc=$?"
printf 'x\n' > f
sed p f nofile
echo "rc=$?"
sed '}' /dev/null
echo "rc=$?"
