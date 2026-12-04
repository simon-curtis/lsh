# traps on EXIT, ERR and a signal sent with kill to a subshell
trace=()
on_exit() { echo "exit trap: ${trace[*]}"; }
trap on_exit EXIT

(
    trap 'echo "inner exit $?"' EXIT
    echo inside
    exit 4
)
echo "subshell returned $?"
trace+=(a)

trap 'echo "ERR rc=$?"' ERR
false
true
(exit 7)
if false; then :; fi
false || true
! false
f() { return 5; }
f
trap - ERR
false
trace+=(b)

trap 'echo got-usr1; trace+=(usr1)' USR1
kill -USR1 $BASHPID
echo "after signal"
trap '' INT
kill -INT $BASHPID
echo "INT ignored"
tmp=$PWD/scratch
mkdir "$tmp"
trap 'rm -rf "$tmp"; echo "removed scratch"; on_exit' EXIT
touch "$tmp/a" "$tmp/b"
ls "$tmp"
trace+=(c)
exit 12
