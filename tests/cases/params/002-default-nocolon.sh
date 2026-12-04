# ${x-word} treats an empty value as set
unset u; e=; s=v
echo "[${u-d}] [${e-d}] [${s-d}]"
set -- ""; echo "[${1-d}] [${2-d}]"
echo "[${u-}]"
