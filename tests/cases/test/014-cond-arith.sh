# -eq in [[ ]] evaluates arithmetic
x=5
[[ x -eq 5 ]] && echo name
[[ 2+3 -eq x ]] && echo expr
[[ $x -gt 4 && 010 -eq 8 ]] && echo octal
