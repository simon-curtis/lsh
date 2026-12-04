# saving and restoring stdout and stderr with exec
exec 3>&1 4>&2
exec 1>log 2>&1
echo out; echo err >&2
exec 1>&3 2>&4 3>&- 4>&-
echo restored
cat log
