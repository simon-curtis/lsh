# ${x@a} prints attributes and ${x@A} an assignment
x='v w'
echo "${x@A}"
declare -i n=5
echo "[${n@a}]" "${n@A}"
declare -r ro=1
echo "[${ro@a}]"
arr=(1); declare -A m=([k]=v); export ex=1
echo "[${arr@a}] [${m@a}] [${ex@a}] [${x@a}]"
