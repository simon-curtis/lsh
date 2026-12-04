# declare -p prints a reusable form
s='a "q" $d'; declare -i n=5; export e=1; declare -r r=2
declare -p s n e r
declare -p nope 2>/dev/null; echo $?
empty=; declare -p empty
declare declared_only; declare -p declared_only
