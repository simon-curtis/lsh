# the EXIT trap sees $? and the status is kept
trap 'echo "leaving $?"' EXIT
exit 3
echo not-reached
echo also-not-reached
