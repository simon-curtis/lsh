# exec redirections in ( ) do not escape
( exec > f; echo inside )
echo outside
cat f
( exec 2>/dev/null; echo e >&2 )
echo $?
