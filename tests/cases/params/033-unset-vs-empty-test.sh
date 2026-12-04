# the ${x+set} idiom distinguishes unset from empty
check() { if [ -z "${v+set}" ]; then echo unset; elif [ -z "$v" ]; then echo empty; else echo "value $v"; fi; }
unset v; check
v=; check
v=0; check
exit 7
