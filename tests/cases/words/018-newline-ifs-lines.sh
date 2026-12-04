# IFS set to newline iterates over lines with spaces intact
printf 'first line\n\nsecond line\n' > f
IFS=$'\n'
for l in $(cat f); do echo "<$l>"; done
set -- $(cat f)
echo $#
exit 3
