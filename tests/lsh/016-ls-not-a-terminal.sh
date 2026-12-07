# an interactive shell lists as ls does where the output is not a terminal
mkdir d; touch d/b.txt d/.hidden; mkdir d/a
printf '%s\n' 'ls d' 'ls d | cat' | "$BASH" -i 2>/dev/null
