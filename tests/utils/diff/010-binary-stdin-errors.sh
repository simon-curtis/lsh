printf 'a\0b' > b1
printf 'a\0c' > b2
diff b1 b2
echo "rc=$?"
diff b1 b1
echo "rc=$?"
printf 'x\n' > f1
printf 'y\n' | diff f1 -
diff nope f1 2>&1
echo "rc=$?"
diff f1 2>&1
echo "rc=$?"
diff f1 f1 f1 2>&1
echo "rc=$?"
