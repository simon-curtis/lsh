mkdir parts
echo 'echo "in parts $1"' > parts/one
echo 'echo here' > one
check() { (body=$1; set -- a b; eval "$body"; echo "$? $#") 2>&1 | sed "s/.*line [0-9]*: //"; }
check 'shift 1 2'
check 'shift word'
check 'shift 5'
check 'shift -1'
check 'shopt -s shift_verbose; shift 5'
check 'returns() { return 1 2; echo unreached; }; returns'
check 'exit 1 2'
check 'exit word'
check '. -p parts one first'
check '. -p missing:parts one'
check '. -p missing one'
check '. -p'
check '. one'
check '.'
check '. ./parts'
check 'source'
exit 3 4 2> /dev/null
echo "$?"
exit word 2> /dev/null
echo "$?"
