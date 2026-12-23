declare last={1,2}
export left={a,b}c right=x{1..3}
echo "$last $left $right"
show() {
    local open={p,q} double="{1,2}" single='{3,4}'
    echo "$open $double $single"
}
show
plain={1,2}
echo "$plain"
declare -a list={1,2}
declare -p list
readonly once={5,6} 2>/dev/null
echo "$? $once"
