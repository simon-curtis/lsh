# < reads a file, a missing file fails without running the command
printf '3\n1\n2\n' > f
sort < f
cat 2>/dev/null < missing; echo $?
2>/dev/null echo not-run < missing
echo $?
