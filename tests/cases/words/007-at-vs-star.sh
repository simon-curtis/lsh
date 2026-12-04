# "$@" keeps arguments, "$*" makes one, unquoted forms split
set -- 'a  b' '' c
printf '1<%s>\n' "$@"
printf '2<%s>\n' "$*"
printf '3<%s>\n' $@
printf '4<%s>\n' $*
