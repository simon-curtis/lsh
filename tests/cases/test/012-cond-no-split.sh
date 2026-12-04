# [[ ]] does not split or glob its words
touch g1 g2
x='a b' y='*' e=
[[ $x == 'a b' ]] && echo nosplit
[[ $y == '*' ]] && echo noglob
[[ -z $e && -n $x ]] && echo empty-ok
[[ $e ]] || echo bare-empty
[[ $x ]] && echo bare
