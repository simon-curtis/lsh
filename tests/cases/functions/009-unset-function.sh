# unset -f removes a function
f() { echo f; }
f
unset -f f
f 2>/dev/null
echo $?
g() { :; }; g=var
unset g
type -t g; echo "[${g-unset}]"
unset g
type -t g || echo gone
