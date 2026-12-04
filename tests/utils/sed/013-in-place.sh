printf 'a\nb\n' > f
sed -i 's/a/A/' f
cat f
sed -i.bak 's/b/B/' f
cat f f.bak
printf 'x\n' > g
printf 'y\n' > h
sed -i '1i\top' g h
cat g h
