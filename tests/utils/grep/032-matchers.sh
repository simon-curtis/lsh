exec 2>&1
printf 'x\na.c\n' > f
for one in E F G P; do
    for two in E F G P; do
        echo "-$one -$two:"
        grep -$one -$two x f
        echo "rc=$?"
    done
done
grep -EF x f
grep x f -E -E -F
grep --basic-regexp --fixed-strings x f
grep -q -s -E -G x f
echo "rc=$?"
grep -E -F
echo "rc=$?"
grep -E -F -m z x f
grep -m z -E -F x f
grep -E -F -f nofile f
grep -f nofile -E -F f
echo "rc=$?"
