# local variables are restored on return
x=global
f() { local x=inner y; y=2; echo "$x $y"; }
f
echo "$x [${y-unset}]"
g() { local x; echo "[${x-unset}]"; x=set; }
g
echo "$x"
