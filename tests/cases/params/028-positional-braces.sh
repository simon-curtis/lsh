# parameter operators work on positional parameters
set -- /a/b.c '' xyz
echo "${1##*/}" "${1%.c}"
echo "${2:-empty}" "${2-set}."
echo "${4:-none}" "${#3}" "${3:1}" "${3^^}"
