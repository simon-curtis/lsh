# type -t classifies names
f() { :; }
for n in f echo cd [ test if for '{' '[[' cat no_such_zz; do
  t=$(type -t "$n")
  echo "$n:$t:$?"
done
