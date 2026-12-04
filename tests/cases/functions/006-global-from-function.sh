# assignments without local are global, declare is local
f() { a=1; declare b=2; declare -g c=3; local d=4; }
f
echo "[$a] [$b] [$c] [$d]"
g() { local x=1; declare -g x=2; echo $x; }; g; echo "[${x-unset}]"
