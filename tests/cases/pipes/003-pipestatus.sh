# PIPESTATUS holds each status
(exit 1) | (exit 0) | (exit 3)
echo "${PIPESTATUS[@]}"
true | false
st=("${PIPESTATUS[@]}")
echo "${st[0]} ${st[1]} ${#st[@]}"
false
echo "${PIPESTATUS[*]}"
