# the last positional parameter through indirection and slicing
set -- one two three
echo "${!#}"
echo "${@: -1}"
echo "${@:$#}"
echo "${@:1:$#-1}"
