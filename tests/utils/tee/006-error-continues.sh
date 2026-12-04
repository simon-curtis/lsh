printf 'x\n' | tee nodir/a ok1 ok2 > /dev/null
echo "rc=$?"
cat ok1 ok2
