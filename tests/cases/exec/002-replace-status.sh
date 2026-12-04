# the status is that of the exec'd program
echo a
exec env grep -q zz /dev/null
echo not-reached
exit 0
