printf 'old\n' > old
printf 'new\n' > new
touch -d 2001-01-01 old
touch -d 2002-01-01 new
mv --update=older old new
echo "rc=$?"
cat old new
mv --update=none old new
echo "rc=$?"
mv --update=none-fail old new
echo "rc=$?"
cat old new
mv --update=sometimes old new
echo "rc=$?"
mv --update=all old new
echo "rc=$?"
cat new
ls
