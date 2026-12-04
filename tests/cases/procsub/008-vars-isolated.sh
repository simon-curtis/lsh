# the inside of a substitution is a subshell
x=1
cat <(x=2; echo $x)
echo $x
cat <(exit 3); echo $?
