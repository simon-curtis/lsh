{
declare -n r=1x; echo $?
declare -n r=; echo $?
declare -n r='a b'; echo $?
declare -n r=r; echo $?
declare -n r='r[1]'; echo $?
declare -p r
a=(1); declare -n a; echo $?
declare -n a=x; echo $?
declare -n s=(1); echo $?
x=1; declare -n x; echo $?
declare -n q; q=x; q=5; declare -p q x
declare -n empty; empty=(1 2); declare -p empty
declare -n later; (later=7; echo no); echo $?
(later=; echo no); echo $?
read later <<< y; later=3; declare -p later y
} 2>&1 | sed 's/^[^ ]*: line [0-9]*: //'
declare -n one=two; declare -n two=three; three=5; echo "$one ${!one} ${!two}"; one=6; declare -p three
declare -n arr=list; list=(1 2); echo "${arr@A} ${arr[@]@A}"
