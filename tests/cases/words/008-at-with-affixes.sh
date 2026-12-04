# text around "$@" attaches to the first and last argument
set -- one two three
printf '<%s>\n' "pre-$@-post"
set -- solo
printf '<%s>\n' "[$@]"
set --
printf '<%s>\n' "[$@]"
f() { echo $#; }
f "$@"
f "$*"
f a"$@"
