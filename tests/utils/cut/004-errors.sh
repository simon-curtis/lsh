cut f
echo "rc=$?"
cut -f0 /dev/null
echo "rc=$?"
cut -d ab -f1 /dev/null
echo "rc=$?"
printf 'a\n' | cut -c1 - nofile
echo "rc=$?"
