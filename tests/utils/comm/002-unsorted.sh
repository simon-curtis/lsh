printf 'b\na\n' > x
printf 'a\nb\n' > y
comm x y
echo "rc=$?"
comm --nocheck-order x y
echo "rc=$?"
