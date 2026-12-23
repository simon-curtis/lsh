{
readonly fixed=1
for option in -x +x -l -u -c -i -a -A -t +t -n +n -r +r +i -g; do declare $option fixed; echo "$option $?"; done
readonly list=(1)
declare -a list; echo $?
declare -A list; echo $?
declare -p list
declare 1x=2 good=3; echo "$? $good"
declare a-b; echo $?
declare ''; echo $?
declare new[1]; echo $?; declare -p new
export elem[1]=3; echo $?
readonly 'a b'; echo $?
arrays() { declare -a kept=(1); declare +a kept; echo $?; declare +a kept=3; echo $?; declare -p kept; }
arrays
declare -p PATH=3; echo $?
export -p nope; echo $?
unset -fv x; echo $?
declare -i bad=1/0
echo "next $?"
} 2>&1 | sed 's/^[^ ]*: line/line/'
