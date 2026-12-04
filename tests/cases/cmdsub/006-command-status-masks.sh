# a command's own status wins over the substitution in its arguments
echo $(exit 5); echo $?
f() { local v=$(false); echo "local $?"; local w; w=$(false); echo "split $?"; }
f
export E=$(false); echo $?
declare d=$(exit 2); echo $?
