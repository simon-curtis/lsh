# -z -n = != and the one-argument form
e= s=x
[ -z "$e" ] && echo z
[ -n "$s" ] && echo n
[ "$s" = x ] && echo eq
[ "$s" == x ] && echo eqeq
[ "$s" != y ] && echo ne
[ "$s" ] && echo one-arg
[ "$e" ] || echo one-arg-empty
[ ] || echo no-args
test; echo $?
