# -v tests whether a variable or element is set
unset u; e=
[ -v u ] || echo u-unset
[ -v e ] && echo e-set
[[ -v e && ! -v u ]] && echo cond
a=(x y); declare -A m=([k]=)
[[ -v a[1] ]] && echo elem
[[ -v a[5] ]] || echo no-elem
[[ -v m[k] ]] && echo key
[[ -v m[z] ]] || echo no-key
set -- p
[[ -v 1 ]] && echo positional
