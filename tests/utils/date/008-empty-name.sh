exec 2>&1
export LC_ALL=C
date -r ''
echo "rc=$?"
date --reference= +%s
echo "rc=$?"
