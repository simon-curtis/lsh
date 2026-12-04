# exit inside a substitution leaves only the substitution
v=$(echo a; exit 2; echo b)
echo "$v $?"
v=$(echo a; exit 2) || echo "handled $?"
exit 11
