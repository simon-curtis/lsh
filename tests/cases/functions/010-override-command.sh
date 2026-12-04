# a function overrides a command and command bypasses it
cat() { echo wrapped; command cat "$@"; }
echo data > f
cat f
command cat f
echo() { builtin echo "[echo] $*"; }
echo hi
unset -f echo cat
echo plain
