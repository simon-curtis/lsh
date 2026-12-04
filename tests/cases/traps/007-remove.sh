# trap - removes and a new trap replaces
trap 'echo one' EXIT
trap 'echo two' EXIT
( trap - EXIT; echo no-trap-in-sub )
echo a
trap - EXIT
echo b
