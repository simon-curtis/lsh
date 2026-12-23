printf 'x\n' > a
touch -d '2001-02-03 04:05:06.1234567Z' a
for option in -p -a --preserve=timestamps; do
    cp $option a b
    [ a -nt b ] || [ a -ot b ] || echo "$option same time"
done
printf 'old\n' > old
printf 'new\n' > new
touch -d @1000000000.25 old
touch -d @1000000000.5 new
cp -u old new
cat new
cp -u new old
cat old
printf 'newer\n' > new
touch -d @1000000000.7500001 new
touch -d @1000000000.75 old
cp -u new old
cat old
mkdir tree
printf 'in\n' > tree/in
touch -d @1000000000.125 tree/in tree
cp -a tree copy
stat -c '%n %.3Y' copy copy/in
