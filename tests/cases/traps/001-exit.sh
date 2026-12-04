# trap EXIT runs when the script ends
trap 'echo bye' EXIT
echo hi
f() { exit 0; }
f
echo not-reached
