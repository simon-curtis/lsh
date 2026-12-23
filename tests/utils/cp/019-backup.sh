write() { printf '%s\n' "$1" > "$2"; }
write 1 a; write 2 b
cp -b a b
write 3 a
cp -v --backup=t a b
write 4 a
cp -b a b
write 5 a
cp -S .old a b
write 6 a
cp --backup=simple --suffix=.own a b
cp -b b b
echo "rc=$?"
cp -bf b b
echo "rc=$?"
for name in *; do echo "$name: $(cat "$name")"; done
mkdir -p from to/from
write 7 from/a
write 8 to/from/a
cp -rb from to
cat to/from/a to/from/a~
write 9 'a~'
cp -b 'a~' a
echo "rc=$?"
cat a 'a~'
