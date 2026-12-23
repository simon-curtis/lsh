filtered() { "$@" 2>&1 | sed 's/^.*line [0-9]*: //'; }
value=5 list=(1 2)
bad() {
    echo "before"
    eval "echo $1"
    echo "after $?"
}
for word in '${value@Z}' '"${value@ }"' '${list[@]@Z}' '${@@Z}' '${unset_one@Z}'; do
    filtered bad "$word"
done
declare -a declared
echo "${declared[@]@a}|${declared@a}|${gone[@]@a}|${list[@]@a}|${list[*]@A}"
prompt='\$ $((1+1)) \[mark\]w\\'
[ $UID = 0 ] || echo "${prompt@P}"
