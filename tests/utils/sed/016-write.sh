printf '1\n2\n3\n' > f
sed -n '/2/w out' f
cat out
sed 's/3/x/w changed' f
cat changed
sed -n '2r f' f
