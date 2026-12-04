env -i A=1 printenv B
echo "rc=$?"
env -i A=1 printenv A B C
echo "rc=$?"
printenv -x 2>/dev/null
echo "rc=$?"
