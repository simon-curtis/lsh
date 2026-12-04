# exec replaces the shell without running the EXIT trap
trap 'echo trap' EXIT
echo a
exec echo b
echo not-reached
