# ${!x} expands the variable named by x
target=hit; ref=target
echo ${!ref}
set -- one two three
n=2; echo ${!n}
arr=(p q r); r='arr[2]'; echo ${!r}
echo "${!ref:-d}" "${!ref^^}"
unset target
echo "[${!ref-gone}]"
