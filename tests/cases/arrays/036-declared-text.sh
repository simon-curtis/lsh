declare -a list='(1 $((1 + 1)) "a b" $(echo hi))'; declare -p list
declare 'list=(1 2)'; declare 'list+=(3)'; declare -p list
declare -A map; declare 'map=([a]=1)'; declare -p map
declare 'plain=(1 2)'; declare -p plain
readonly -a fixed='(4 5)'; declare -p fixed
declare -a open='(1'; declare -p open
value='(7 8)'; list=$value; declare -p list
declare list=$value; declare -p list
f() { local -a inner='(1 2)'; declare -p inner; }; f
