# word splitting under different IFS values
show() { printf '%d:' $#; printf '<%s>' "$@"; echo; }
data='  a  b::c: :d  '
show $data
IFS=:
show $data
IFS=': '
show $data
IFS=
show $data
unset IFS
show $data
IFS=,
csv=',a,,b,'
show $csv
show "$csv"
arr=(x 'y z' w)
show "${arr[*]}"
show ${arr[*]}
show "${arr[@]}"
set -- p 'q,r' s
show "$*"
show $*
show "$@"
joined="${arr[*]}"
echo "$joined"
IFS=$'\n'
lines=$'one two\nthree\n\nfour five'
show $lines
IFS=' '
glob='*.nothing ? [z]'
set -f
show $glob
set +f
unset IFS
empty=
show $empty
show "$empty"
show $empty "" ${unset_var-} "${unset_var-}"
set --
show "$@"
show "x$@y"
