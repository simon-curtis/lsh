touch -d @1000 f
touch -a -d @2000 f
stat -c '%X %Y' f
touch -m -d @3000 f
stat -c '%X %Y' f
