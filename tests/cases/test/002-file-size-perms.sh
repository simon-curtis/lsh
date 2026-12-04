# -s -r -w -x
touch empty; echo x > full; mkdir d
[ -s empty ] || echo empty-no-size
[ -s full ] && echo full-has-size
[ -r full ] && echo readable
[ -w full ] && echo writable
[ -x full ] || echo not-executable
[ -x d ] && echo dir-searchable
test -s nope; echo $?
