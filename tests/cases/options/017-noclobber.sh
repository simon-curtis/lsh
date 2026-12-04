# set -o noclobber with append and force
set -o noclobber
echo 1 > f
{ echo 2 > f; } 2>/dev/null || echo refused
echo 3 >> f
cat f
echo 4 >| f
cat f
{ echo 5 &> f; } 2>/dev/null; echo $?
