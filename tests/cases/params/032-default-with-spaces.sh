# the word keeps spaces inside quotes and splits outside
unset u
x="${u:-a   b}"
echo "$x"
y=${u:-c   d}
echo "$y"
printf '<%s>\n' ${u:-c   d}
: ${v:="e   f"}
echo "$v"
