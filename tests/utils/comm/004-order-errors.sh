printf 'b\na\n' > x
printf 'c\n' > y
comm x y 2>&1
echo "rc=$?"
comm --check-order x y 2>&1
echo "rc=$?"
comm x
echo "rc=$?"
