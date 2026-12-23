# needs: signal-tools
# set -m in a script gives each job a process group, and fg and bg work
leads() { [ "$(ps -o pgid= -p "$1" | tr -d ' ')" = "$1" ] && echo leads || echo joins; }
/usr/bin/sleep 1 & leads $!
fg; echo "$?"
bg; echo "$?"
kill $!; wait
set -m
case $- in *m*) echo on ;; esac
/usr/bin/sleep 1 & leads $!
kill %1; wait %1; echo "$?"
/usr/bin/sleep 5 & kill -STOP %1; sleep 0.2
jobs
bg; sleep 0.1; jobs
kill %1; wait %1; echo "$?"
"$BASH" -c 'kill -STOP $$; echo resumed; exit 3'; echo "stopped $?"
jobs | cat
fg > /dev/null; echo "fg $?"
"$BASH" -c 'exit 4' & fg > /dev/null; echo "fg $?"
{ /usr/bin/sleep 0.5; echo no; } & sleep 0.2; kill %1; wait %1; echo "group $?"
for turn in 1 2; do "$BASH" -c 'kill -STOP $$; exit 4'; echo "$turn $?"; done
kill -CONT %1; wait %1; echo "$?"
kill -CONT %2; wait %2; echo "$?"
"$BASH" -c 'trap -p' & wait
/usr/bin/sleep 5 & sleep 0.1; kill -INT $!; wait $!; echo "INT $?"
fg; echo "$?"
set +m
/usr/bin/sleep 1 & leads $!
fg; echo "$?"
kill $!; wait $!
echo Ctrl+C
"$BASH" -c 'set -m; "$BASH" -c "kill -INT \$\$"; echo no'; echo "$?"
"$BASH" -c 'set -m; "$BASH" -c "kill -INT \$\$" | cat; echo no'; echo "$?"
"$BASH" -c 'set -m; { "$BASH" -c "kill -INT \$\$"; echo "in $?"; } | cat; echo "$?"'; echo "$?"
"$BASH" -c 'set -m; x=$("$BASH" -c "kill -INT \$\$"; echo "in $?"); echo "$? $x"'; echo "$?"
cat > script <<'END'
set -m
trap 'echo trapped' INT
"$BASH" -c 'kill -INT $$'; echo no
echo "next $?"
END
"$BASH" script; echo "$?"
