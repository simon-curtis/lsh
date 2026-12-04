# printf with no arguments is a usage error
printf 2>/dev/null; echo $?
printf ''; echo $?
printf '%s' ''; echo $?
printf -- 2>/dev/null; echo $?
