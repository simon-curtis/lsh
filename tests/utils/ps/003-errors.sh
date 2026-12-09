ps -p abc 2>&1
echo "rc=$?"
ps -o bogus 2>&1
echo "rc=$?"
ps -o pid,nosuch=X -p $$ 2>&1 | head -1
