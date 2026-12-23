trap 'echo chld' CHLD
/bin/true; echo set
trap '' CHLD
/bin/true; (exit 4); echo "ignored $?"
(exit 5) & wait $!; echo "waited $?"
trap -p CHLD
( trap 'echo inner' CHLD; /bin/true; echo subshell )
trap - CHLD
/bin/true; word=$(echo x); echo "removed $word"
trap -p CHLD
trap 'echo again' SIGCHLD
/bin/true; echo again
trap 'echo number' 17
/bin/true; echo number
kill -CHLD $$; echo "no child ended"
( kill -CHLD $$ ); echo "one child ended"
rm -f ready gate
( trap 'echo inner' CHLD; : > ready; while [ ! -e gate ]; do :; done; echo "job signalled" ) & job=$!
while [ ! -e ready ]; do :; done
trap - CHLD
kill -CHLD $job; : > gate; wait $job; rm -f ready gate
