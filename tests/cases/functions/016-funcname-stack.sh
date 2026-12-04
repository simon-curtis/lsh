# FUNCNAME holds the call stack
a() { b; }
b() { echo "${FUNCNAME[*]}"; echo ${#FUNCNAME[@]}; }
a
echo "[${FUNCNAME[0]}]"
