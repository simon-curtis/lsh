# operators on "$@" apply to each positional parameter
set -- a.txt b.txt 'c d.txt'
printf '<%s>\n' "${@%.txt}"
printf '<%s>\n' "${@/#/-I}"
printf '<%s>\n' "${*^^}"
printf '<%s>\n' "${@:2}"
