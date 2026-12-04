# -e -f -d on files and directories
touch f; mkdir d
for p in f d nope; do
  for op in -e -f -d; do
    [ $op $p ]; printf '%s%s=%d ' $op $p $?
  done
  echo
done
