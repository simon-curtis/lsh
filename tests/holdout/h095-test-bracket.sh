# file and string tests with [, test and [[
mkdir d; touch empty; echo data > full
for f in d empty full missing; do
    r=
    [ -e $f ] && r+=e
    [ -f $f ] && r+=f
    [ -d $f ] && r+=d
    [ -f $f -a -s $f ] && r+=s
    [ -r $f ] && r+=r
    [ -w $f ] && r+=w
    echo "$f: ${r:--}"
done
t() { "$@"; echo "$* -> $?"; }
t test -z ""
t test -n ""
t [ a = a ]
t [ a != a ]
t [ 007 -eq 7 ]
t [ 007 = 7 ]
t [ -5 -lt 3 ]
t [ ! -e missing ]
t [ a = a -a b = c ]
t [ a = a -o b = c ]
t [ \( x \) ]
t [ ]
t [ "" ]
t [ -n ]
t test 1 -ge 2
t [ x -eq 1 ] 2>/dev/null
unset u; empty_var=
[[ -v u ]] || echo "u unset"
[[ -v empty_var ]] && echo "empty_var set"
[ -z $u ] && echo "unquoted unset is empty"
[[ $u == "" && ( -d d || -f d ) ]] && echo compound
[[ full -nt missing ]] && echo newer-than-missing
[[ abc == a?c && abc != "a?c" ]] && echo glob-vs-literal
[[ "a b" =~ ^a[[:space:]]b$ ]] && echo regex-space
re='a.c'; [[ abc =~ $re ]] && ! [[ abc =~ "$re" ]] && echo quoted-regex-literal
