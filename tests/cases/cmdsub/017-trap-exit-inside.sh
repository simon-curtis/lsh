# an EXIT trap set inside a substitution runs into its output
v=$(trap 'echo bye' EXIT; echo hi)
echo "$v"
w=$(trap "echo in-trap" EXIT; exit 3)
echo "$? $w"
