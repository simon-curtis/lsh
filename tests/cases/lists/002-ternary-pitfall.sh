# a && b || c runs c when b fails
true && false || echo ran-c
false || true && false || echo again
true && true || echo skipped
echo $?
