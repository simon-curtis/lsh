# %q output reads back as the same string
for v in plain 'a b' "it's" '' '*' '$x;y|z' $'t\tn\n' '~' '#h'; do
  q=$(printf '%q' "$v")
  printf '%s\n' "$q"
  eval "back=$q"
  [ "$back" = "$v" ] || echo MISMATCH
done
