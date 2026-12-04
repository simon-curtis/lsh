# trap on 0 is the EXIT trap
trap 'echo zero' 0
echo body
exit 2
echo not-reached
