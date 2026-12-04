# ${!prefix*} and ${!prefix@} list matching variable names
zz_b=2 zz_a=1 zz_c=3
echo ${!zz_*}
printf '<%s>\n' "${!zz_@}"
IFS=,; echo "${!zz_*}"
unset IFS
echo "[${!nothing_here_*}]"
for v in "${!zz_@}"; do echo "$v=${!v}"; done
