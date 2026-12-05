printf '[%s]\n' "$IFS" | od -c | head -1
saved=$IFS; IFS=,; IFS=$saved; words="a b c"; set -- $words; echo "fields $#"
declare -p IFS OPTERR COMP_WORDBREAKS
declare -p UID EUID PPID | sed 's/"-*[0-9]*"/N/'
declare -p RANDOM SRANDOM SECONDS BASHPID | sed 's/"[0-9]*"/N/'
[[ -n $HOSTNAME ]] && echo "hostname set"
pushd / >/dev/null; declare -p DIRSTACK | sed "s|$OLDPWD|OLD|"; popd >/dev/null
x=$'a\001b\E\177\a\b\f\v\r\n\t\\$\'"'; declare -p x
a=($'p\tq' "r s"); declare -p a
declare -A h=([$'k\tk']=$'v\nv'); declare -p h
