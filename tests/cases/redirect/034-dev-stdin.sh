echo in | { cat < /dev/stdin; }
echo arg | cat /dev/stdin
echo fd0 | cat /dev/fd/0
echo read | { read x < /dev/fd/0; echo "$x"; }
echo loop | while read l; do echo "$l"; done < /dev/stdin
{ echo three > /dev/fd/3; } 3>&1
first() { head -n 1 /dev/stdin; }
printf 'function\nmore\n' | first
{ echo to stdout > /dev/stdout; } | sed 's/^/piped /'
cat /dev/fd/9 2>&1
{ echo x > /dev/fd/9; } 2> /dev/null || echo "fd 9 is closed"
