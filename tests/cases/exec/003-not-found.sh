# a failed exec ends a non-interactive shell with 127
echo a
exec 2>/dev/null
exec no_such_program_zz
echo not-reached
echo also
