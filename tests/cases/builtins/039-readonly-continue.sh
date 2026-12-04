# a failed readonly assignment in a script sets status 1 and continues
readonly r=1
exec 2>/dev/null
echo before
r=2
echo "after $? $r"
