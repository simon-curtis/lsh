# indirect expansion, name listing and transformation operators
color_red=31 color_green=32 color_blue=34
for var in "${!color_@}"; do
    echo "$var -> ${!var}"
done
pick=color_green
echo "${!pick}"
arr=(a b c)
ref='arr[1]'
echo "${!ref}"
ref='arr[@]'
echo "${!ref}"
q="it's \$HOME"
quoted=${q@Q}
eval "back=$quoted"
[ "$back" = "$q" ] && echo "roundtrip ok"
esc='tab\there'
echo "${esc@E}"
declare -i num=5
declare -r fixed=1
declare -x exported=1
echo "${num@a} ${fixed@a} ${exported@a} ${arr@a}"
handlers=(start:do_start stop:do_stop)
do_start() { echo "starting $1"; }
do_stop() { echo "stopping $1"; return 3; }
for h in "${handlers[@]}"; do
    event=${h%:*} fn=${h#*:}
    "$fn" "$event-service"
    echo "$event returned $?"
done
cmd=(printf '%s;' 'a b' c)
"${cmd[@]}"; echo
set -- x y z
n=2
echo "${!n} ${!#}"
echo "${@:2:1} ${*: -2}"
(fixed=2) 2>/dev/null || echo "readonly rejected"
