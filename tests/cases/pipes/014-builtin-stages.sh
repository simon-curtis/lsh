# builtins in pipelines
echo -n abc | wc -c | tr -d ' '
printf '%s\n' z y | sort
x=1; export x; env | grep '^x='
pwd | grep -c /
type -t echo | grep -c builtin
