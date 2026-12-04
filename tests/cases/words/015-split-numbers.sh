# the results of arithmetic expansion are split too
IFS=0
set -- $((10203))
echo $#
printf '<%s>\n' "$@"
printf '<%s>\n' "$((10203))"
