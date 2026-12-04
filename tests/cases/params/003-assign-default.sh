# ${x:=word} and ${x=word} assign
unset a b; c=
: ${a:=one} ${b=two} ${c=three}
echo "[$a] [$b] [$c]"
echo "[${c:=four}] [$c]"
: "${d:=a  b}"; echo "[$d]"
