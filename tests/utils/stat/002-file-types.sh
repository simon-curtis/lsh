stat -c '%F' /dev/null
echo in | stat -L -c '%F' /dev/stdin
ls -l /dev/null | cut -c1
find /dev/null -maxdepth 0 -printf '%y %p\n'
find /dev -maxdepth 1 -type c -name null
