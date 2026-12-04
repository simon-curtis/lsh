# empty IFS disables splitting
IFS=
x='a b  c'
printf '<%s>\n' $x
set -- one two
printf '<%s>\n' "$*"
printf '<%s>\n' $*
printf '<%s>\n' $@
y="$*"; echo "$y"
