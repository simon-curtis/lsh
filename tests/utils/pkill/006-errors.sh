pkill 2>&1
echo "rc=$?"
pkill one two 2>&1
echo "rc=$?"
pkill -P abc sleep 2>&1
echo "rc=$?"
pkill -P $$ abcdefghijklmnopq 2>&1
echo "rc=$?"
pkill -0 -x -u 0 -p 1 '.*' 2>&1
echo "rc=$?"
