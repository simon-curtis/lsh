# the target is expanded and an ambiguous redirect fails
n='my file'
echo spaced > "$n"
cat "my file"
t='a b'
{ echo x > $t; } 2>/dev/null; echo $?
[ -e a ] || echo not-created
e=
{ echo x > $e; } 2>/dev/null; echo $?
{ echo ok > ${n}.txt; } 2>/dev/null; echo $?
