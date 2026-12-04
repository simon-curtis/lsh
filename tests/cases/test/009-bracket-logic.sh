# ! -a -o and parentheses in [
[ ! -e nope ] && echo not
[ -n a -a -n b ] && echo and
[ -n "" -o -n b ] && echo or
[ \( -n a -o -n "" \) -a ! -n "" ] && echo grouped
[ ! "" ] && echo not-empty-string
[ ! = ! ] && echo bang-equals
[ -n = -n ] && echo op-as-operand
