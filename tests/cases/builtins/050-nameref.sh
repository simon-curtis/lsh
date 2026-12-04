# declare -n references another variable
target=1
declare -n ref=target
echo $ref; ref=2; echo $target
echo ${!ref}
unset -n ref; echo $target
add() { local -n arr=$1; arr+=("$2"); }
list=(); add list a; add list 'b c'; echo ${#list[@]} "${list[1]}"
