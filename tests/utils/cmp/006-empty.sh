: > e
: > f
cmp e f
echo "rc=$?"
printf 'x' > g
cmp e g
echo "rc=$?"
