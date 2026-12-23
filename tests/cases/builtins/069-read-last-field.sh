show() { printf '[%q]' "$@"; echo; }
fields() {
    local IFS=$1 first second third
    read first second third <<< "$2"
    show "$first" "$second" "$third"
}
fields ' :' 'x:y:z : '
fields ' :' 'x:y:z :: '
fields ' :' 'x:y:z : w'
fields ' :' 'x:y: z :w: '
fields ' :' ' : :x : y'
fields ' :' 'x : y :'
fields ' :' 'x'
fields ' :' ''
fields ':' 'x:y:z:'
fields ':' 'x:y:z::'
fields ':' 'x:y: z :'
fields $'\t,' $'x,\ty\t,z\t,\t'
fields ' ' 'x  y  z\ \  '
fields ' :' 'x y z\: '
fields ' :' 'x y z w\ '
fields $'\r' $'x\r\ry\r'
fields $':\v' $'x\v:y:z:\v'
fields $'\f ' $'x\f \fy z\f'
IFS=' :' read only <<< ' x : '
show "$only"
IFS=' :' read only <<< ' x :: '
show "$only"
IFS=$'\r' read -r line <<< $'from Windows\r'
show "$line"
IFS=' :' read -a list <<< ' x : y::z : '
show "${list[@]}"
IFS=$'\r:' read -a list <<< $'\rx\r\r:y\r'
show "${list[@]}"
