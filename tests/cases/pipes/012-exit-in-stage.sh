# exit inside a stage ends only that stage
echo a | exit 3
echo "after $?"
{ exit 4; } | cat
echo "${PIPESTATUS[0]}"
exit 2 | true
echo still-here
