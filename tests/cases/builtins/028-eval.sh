# eval concatenates its arguments and runs them
eval 'a=1; b=2'
echo $a$b
eval echo '$a' "\$b"
cmd='echo "x  y" | tr a-z A-Z'
eval "$cmd"
name=dyn; eval "$name=value"; echo $dyn
eval; echo $?
eval false; echo $?
eval 'exit 3'
echo no
