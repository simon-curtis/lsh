# set -e inside groups, loops and case
set -e
{ false || true; }
for i in 1 2; do [ $i = 3 ] && echo three; done
echo after-loop $?
case x in x) false && : ;; esac
echo after-case $?
f() { [ -n "" ] && echo no; }
echo before-f
f
echo not-reached
