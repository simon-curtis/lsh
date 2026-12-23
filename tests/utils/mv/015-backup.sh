write() { printf '%s\n' "$1" > "$2"; }
write 1 a; write 2 b
mv -b a b
write 3 a
mv -v --backup=numbered a b
write 4 a
mv --backup=existing a b
write 5 a
mv --backup=simple -S .old a b
write 6 a
VERSION_CONTROL=never SIMPLE_BACKUP_SUFFIX=.env mv -b a b
write 7 a
mv --backup=none a b
write 8 a
mv --backup=wrong a b
echo "rc=$?"
mv -b -n a b
echo "rc=$?"
for name in *; do echo "$name: $(cat "$name")"; done
mkdir -p from/tree to/tree
write 9 from/tree/new
write 10 to/tree/old
mv -b from/tree to
find from to | sort
