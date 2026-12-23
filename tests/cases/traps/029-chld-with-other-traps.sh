trap 'echo chld' CHLD
trap 'echo "err $?"' ERR
/bin/false; echo a
(exit 2); echo b
/bin/true | /bin/false; echo c
false; echo d
trap - ERR
( set -e; trap 'echo inner' CHLD; trap 'echo "exit $?"' EXIT; (exit 4); echo unreached ); echo "status $?"
trap '/bin/true; echo usr1' USR1
kill -USR1 $$; echo e
trap 'echo exit; /bin/true; echo end; (exit 1)' EXIT
(exit 3)
