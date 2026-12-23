write() { printf '%s\n' "$1" > "$2"; }
write a a; write b b
printf 'n\n' | ln -i a b
echo " rc=$?"
cat b
printf 'y\n' | ln -i a b
echo " rc=$?"
[ a -ef b ] && echo joined
write c c
ln -b c b
echo "rc=$?"
ln -v --backup=numbered c a
ln -f -S .old a b
echo "rc=$?"
ln -f a a
echo "rc=$?"
for name in *; do echo "$name: $(cat "$name")"; done
mkdir directory
ln directory other
echo "rc=$?"
ln -f missing a
echo "rc=$?"
cat a
