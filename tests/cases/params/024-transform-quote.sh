# ${x@Q} quotes a value so that eval gets it back
for x in 'plain' 'a b' "it's" '' '$HOME `x` "q"' $'nl\nhere'; do
  q=${x@Q}
  printf '%s\n' "$q"
  eval "y=$q"
  [ "$x" = "$y" ] || echo MISMATCH
done
unset u; echo "[${u@Q}]"
