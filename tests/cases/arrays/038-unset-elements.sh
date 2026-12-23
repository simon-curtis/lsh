readonly -a fixed=(1 2)
unset 'fixed[0]' 2>&1 | sed 's/.*unset/unset/'
unset 'fixed[@]' 2>/dev/null
echo "$? ${fixed[*]}"
readonly -A table=([key]=1)
unset 'table[key]' 2>/dev/null
echo "$? ${table[key]}"
plain=text
unset 'plain[@]' 2>&1 | sed 's/.*unset/unset/'
echo "$plain"
list=(1 2 3)
unset 'list[1]'
declare -p list
unset 'list[*]'
declare -p list
declare -A map=([one]=1 [@]=2)
unset 'map[@]'
declare -p map
unset 'map[*]'
declare -p map
