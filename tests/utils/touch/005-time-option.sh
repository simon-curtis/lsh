touch -d @1000 f
touch --time=access -d @5000 f
stat -c '%X %Y' f
touch --time=mtime -d @6000 f
stat -c '%X %Y' f
touch -t 01020304 g 2>/dev/null
echo "rc=$?"
touch -t 1999.99 h
echo "rc=$?"
