# -L -h -p -S -b -c -g -u -k on ordinary files
touch f
for op in -L -h -p -S -b -g -u -k; do test $op f; printf '%d' $?; done; echo
[ -c /dev/null ] && echo chardev
[ -e /dev/null ] && echo exists
[ -f /dev/null ] || echo not-regular
[ -O f ] && echo owned
[ -G f ] && echo group
