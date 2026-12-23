{
shadow() { local -n r=$1; r+=1; echo "$r"; }
r=1; shadow r; echo "$r"
array() { local -n r=r; r=(1 2); }; array; declare -p r
declare -n one=two; declare -n two=one
(one=1; echo no); echo $?
echo "[$one]"
} 2>/dev/null
own() { local -n q=t; local q=5; declare -p q t; }; own
declare -n fixed=target; readonly fixed
{ (fixed=2; echo no); } 2>&1 | sed 's/^[^ ]*: line [0-9]*: //'
