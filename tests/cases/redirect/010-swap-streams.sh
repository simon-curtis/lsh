# swapping stdout and stderr through a third descriptor
f() { echo out; echo err >&2; }
{ x=$(f 3>&1 1>&2 2>&3 3>&-); } 2>/dev/null
echo "captured=$x"
{ y=$(f 2>&1 1>&3); } 3>&1
echo "y=$y"
