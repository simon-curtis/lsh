# <( ) as a file argument
cat <(echo one) <(echo two)
wc -l <(seq 3) | tr -s " " | cut -d" " -f1
cat <(cat <(echo nested))
echo status=$?
