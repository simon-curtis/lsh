# a search that starts only at lines goes past a million of them
{ yes '' | head -n 1000000; echo xa; } > lines
grep -zcP '(?m)^x' lines
grep -zcP '(?m)^xa$' lines
grep -zcP '(?m)^y' lines; echo "$?"
grep -zcP '^x' lines; echo "$?"
