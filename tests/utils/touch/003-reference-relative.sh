touch -d '2010-10-10 10:10:10' a
touch -r a -d '+1 day' b 2>/dev/null || touch -r a b
stat -c %Y a
touch -d '2001-02-03' c
TZ=UTC stat -c %y c | cut -c1-19
touch -h -d @5000 nosuch 2>&1
echo "rc=$?"
