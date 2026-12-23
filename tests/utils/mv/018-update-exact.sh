printf 'old\n' > old
printf 'new\n' > new
touch -d @1000000000.25 old
touch -d @1000000000.5 new
mv -u old new
cat old new
mv -u new old
cat old
ls
