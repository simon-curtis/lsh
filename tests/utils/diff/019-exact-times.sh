export TZ=UTC
printf 'x\n' > a
printf 'y\n' > b
touch -d '2001-02-03 04:05:06.1234567Z' a
touch -d @1000000000.5 b
diff -u a b
