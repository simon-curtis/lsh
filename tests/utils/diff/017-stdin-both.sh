printf 'a\n' > f
printf 'b\n' | diff - f
printf 'a\n' | diff f -
echo "rc=$?"
