exec 2>&1
echo x 2>/dev/null >&9
echo "$?"
echo x 2>/dev/null >none/x
echo "$?"
echo x 2>errors >none/x
echo "$? $(grep -c 'none/x: No such file' errors)"
{ echo x; } 2>/dev/null >none/x
echo "$?"
( echo x ) 2>/dev/null <none/x
echo "$?"
run() { echo run; }
run 2>/dev/null >none/x
echo "$?"
2>/dev/null >none/x
echo "$?"
exec 2>/dev/null 3>none/x
echo "$?"
echo shown >&2
