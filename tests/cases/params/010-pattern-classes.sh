# removal patterns support ? and bracket expressions
v=abc123def
echo "${v%%[0-9]*}"
echo "${v##*[0-9]}"
echo "${v#[!0-9][^0-9]?}"
w='   pad  '
w="${w#"${w%%[![:space:]]*}"}"
w="${w%"${w##*[![:space:]]}"}"
echo "[$w]"
