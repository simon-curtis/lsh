# && || ! and grouping in [[ ]]
a=1 b=2
[[ $a == 1 && $b == 2 ]] && echo and
[[ $a == 2 || $b == 2 ]] && echo or
[[ ! ( $a == 1 && $b == 3 ) ]] && echo not-group
[[ $a == 2 && $b == 2 || $a == 1 ]] && echo precedence
[[
  -n $a &&
  -n $b
]] && echo multiline
n=0
[[ -n '' && $((n=1)) ]]; echo $n
