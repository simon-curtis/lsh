# an invalid regex gives status 2
re='('
[[ x =~ $re ]] 2>/dev/null
echo $?
re="*("
[[ x =~ $re ]] 2>/dev/null; echo $?
