# closing stdout with exec makes later writes fail
exec 3>&1
exec 1>&-
{ echo lost; } 2>/dev/null
st=$?
exec 1>&3
echo "status=$st"
