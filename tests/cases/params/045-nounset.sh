try() {
    printf '%s => ' "$1"
    (set -u; eval "$1"; echo "goes on") 2>&1 | sed 's/^.*line [0-9]*: //'
}
declare -a declared
empty=()
second=([1]=2)
list=(1 2)
for expression in 'x%a' 'x##a' 'x//a' 'x/%a/b' 'x^' 'x,,' 'x~' 'x@Q' 'x@a' 'x@Z' 'x:1' '#x' '3' '3%a' '#3' '!3' '!x'; do
    try "echo \${$expression}"
done
for expression in '#gone[@]' '#declared[@]' '#declared[*]' '#empty[@]' 'declared[@]' 'gone[@]@Q' 'gone[@]%a' 'gone[*]:1' 'gone[0]' 'list[5]%a' '#list[5]' '#gone[5]' 'second' 'second@Q'; do
    try "echo \${$expression}"
done
try 'echo $1'
try 'echo "$3"'
try 'echo $!'
try 'echo $*$@ ${#@} ${@%a} ${@:5}'
try 'echo ${x-1} ${x:-2} ${x+3} ${x:+4} ${x:=5} ${!y*} ${!gone[@]}'
try 'echo $((gone[1]))'
try 'echo $((list[5])) $((second))'
try '((gone[1]++))'
try 'declare -A map; echo $((map[key]))'
(set -u; echo ${x%a}) 2> /dev/null; echo "status $?"
