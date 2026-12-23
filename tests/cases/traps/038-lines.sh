{
f() {
 echo $LINENO
 nosuch
}
f
echo $LINENO; f; nosuch2

for i in $((1/0)); do :; done
} 2>&1 | sed 's/^[^ ]*: line/line/'
(
case ${x?bad} in
 a) ;; esac
) 2>&1 | sed 's/^[^ ]*: line/line/'
readonly a=1; { ((a=3)); let a=3; } 2>&1 | sed 's/^[^ ]*: line/line/'
