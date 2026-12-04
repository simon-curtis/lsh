# ${x:-word} for unset, empty and set
unset u; e=; s=v
echo "[${u:-d}] [${e:-d}] [${s:-d}]"
echo "[${u}] [${e}]"
echo "${u:-$s and ${e:-x}}"
