# noclobber refuses to overwrite and >| forces it
echo old > f
set -C
{ echo new > f; } 2>/dev/null; echo $?
cat f
echo forced >| f; cat f
echo app >> f; wc -l < f | tr -d ' '
echo fresh > g; cat g
echo ok > /dev/null; echo $?
set +C
echo again > f; cat f
