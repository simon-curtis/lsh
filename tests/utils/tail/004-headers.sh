printf 'x\n' > a
printf 'y\n' > b
tail a b
tail -q -n1 a b
tail -v a
tail -n 1 a nofile b
echo "rc=$?"
