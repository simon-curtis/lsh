# -eq -ne -lt -le -gt -ge
for p in '1 2' '2 2' '3 -3' '010 10' ' 5  5'; do
  IFS=' ' read -r a b <<< "$p"
  for op in -eq -ne -lt -le -gt -ge; do [ $a $op $b ]; printf '%d' $?; done
  echo " $a,$b"
done
[ " 7 " -eq 7 ] && echo spaces-allowed
