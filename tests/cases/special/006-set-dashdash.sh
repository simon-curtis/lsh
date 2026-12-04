# set -- replaces parameters, even ones that look like options
set -- -x --foo -- last
printf '<%s>\n' "$@"
x='p q'
set -- $x
echo $#
set -- "$x"
echo $#
set x y
echo "$*"
