pgrep 2>&1
echo "rc=$?"
pgrep one two 2>&1
echo "rc=$?"
pgrep -P abc sleep 2>&1
echo "rc=$?"
pgrep -v -n -P $$ sleep >/dev/null 2>&1
echo "rc=$?"
pgrep -n -o -P $$ sleep >/dev/null 2>&1
echo "rc=$?"
