trap 'echo chld' CHLD
( /bin/true; echo inside; (exit 1); echo end ); echo "not inherited"
( trap 'echo inner' CHLD; /bin/true; echo inside; (exit 1) ); echo subshell
( trap 'echo inner' CHLD; (exit 2) & wait $!; echo "waited $?" ); echo "subshell job"
{ trap 'echo inner' CHLD; /bin/true; } | cat; echo stage
{ trap 'echo inner' CHLD; /bin/true; echo x; (exit 2) & wait; } & wait; echo job
word=$(trap 'echo inner' CHLD; /bin/true; echo x); echo $word
/bin/sh -c '/bin/true; echo child'; echo "child shell"
fn() { trap 'echo "from ${FUNCNAME[0]}"' CHLD; /bin/true; echo set; }
fn; /bin/true; echo function
trap 'echo chld' CHLD
/bin/true > /dev/null; echo program
{ /bin/true; } > /dev/null; echo group
{ (exit 1); } > /dev/null; echo "group of a subshell"
{ ! (exit 1); } > /dev/null; echo "group of a negated subshell"
{ (exit 1); true; } > /dev/null; echo "group of two"
sleep 0.1 & wait > /dev/null; echo "wait"
/bin/true > $(echo /dev/null); echo "redirected program"
(:) > $(echo /dev/null); echo "redirected subshell"
{ :; } > $(echo /dev/null); echo "redirected group"
cat <<END
$(echo text)
END
echo here-document
read word <<< $(echo text); echo "here-string $word"
VALUE=1 /bin/true; echo "temporary variable"
trap 'echo "value $VALUE"' CHLD
VALUE=1 /bin/true; echo "trap without it"
