mkdir a b
touch a/1 b/2
find a b -type f
find b a -type f
find a nope b 2>&1
echo "rc=$?"
