# -v assignments, var=value operands between files, and escapes in assigned values
printf 'a b\n' > f
awk -v x=5 'BEGIN{print x + 1}'
awk -v s='a\tb' 'BEGIN{print s}'
awk '{print v, $1}' v=1 f v=2 f
awk -v OFS=- '{$1=$1; print}' f
awk '{print n}' n=007 f
awk '{print (n == 7)}' n=007 f
awk -v n=3.0 'BEGIN{print n, n+0}'
awk 'END{print v}' f v=last
