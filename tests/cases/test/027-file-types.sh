echo in | { [ -p /dev/stdin ] && echo "stdin from a pipe is a pipe"; }
[ -c /dev/null ] && echo "/dev/null is a character device"
[ -p /dev/null ] || echo "/dev/null is not a pipe"
[ -S /dev/null ] || echo "/dev/null is not a socket"
[ -b /dev/null ] || echo "/dev/null is not a block device"
[ -c . ] || echo ". is not a character device"
