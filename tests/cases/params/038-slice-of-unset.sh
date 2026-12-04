# a slice of an unset value does not evaluate its offset
x=; echo "[${x:$((1/0))}]"; echo same
echo "[${u:$((1/0))}]"; echo same2
a=(); echo "[${a[@]:$((1/0))}]"; echo same3
