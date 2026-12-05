eval -- 'echo eval'
printf 'echo sourced "$@"\n' > "${TMPDIR:-/tmp}/lsh-dd-$$.sh"
. -- "${TMPDIR:-/tmp}/lsh-dd-$$.sh" one
source -- "${TMPDIR:-/tmp}/lsh-dd-$$.sh" two
rm -f "${TMPDIR:-/tmp}/lsh-dd-$$.sh"
let -- x=3; echo "let $x"
set -- a b c; shift -- 1; echo "shift $1"
g() { return -- 3; }; g; echo "return $?"
for i in 1 2; do break -- 1; done; echo "break $i"
for i in 1 2; do continue -- 1; done; echo "continue $i"
builtin -- echo builtin
hash -- ls 2>/dev/null; echo "hash $?"
alias -- al='echo al'; alias al
unalias -- al; echo "unalias $?"
mapfile -t -- lines <<< $'x\ny'; echo "mapfile ${#lines[@]}"
getopts -- ab: o -a; echo "getopts $o"
kill -l -- 9
kill -0 -- $$; echo "kill $?"
(exit -- 4); echo "exit $?"
