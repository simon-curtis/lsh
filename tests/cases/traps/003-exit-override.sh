# exit inside the EXIT trap changes the status
trap 'echo trap; exit 7' EXIT
exit 1
echo not-reached
echo also-not-reached
