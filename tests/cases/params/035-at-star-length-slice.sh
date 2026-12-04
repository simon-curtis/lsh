# length and slices of positional parameters
set -- a b c d e
echo ${#@} ${#*}
echo "${@:2:2}"
echo "${@: -2}"
echo "[${@:6}]"
echo "${*:4}"
x=("${@:3}"); echo ${#x[@]} "${x[0]}"
