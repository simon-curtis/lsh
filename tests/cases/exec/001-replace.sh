# exec replaces the shell
echo before
exec echo replaced
echo not-reached
echo also-not-reached
