# a syntax error, a missing file, a directory operand, division by zero and a missing -f file
awk 'BEGIN { print 1 +* 2 }' 2>/dev/null
echo "syntax $?"
awk 'BEGIN { if (1) }' 2>/dev/null
echo "syntax $?"
printf 'x\n' > f
awk '{print} END{print "end"}' f nofile 2>/dev/null
echo "missing $?"
mkdir -p d
awk '{print} END{print "end"}' d f 2>/dev/null
echo "directory $?"
awk 'BEGIN{print "before"; x = 1 / 0; print "after"}' 2>/dev/null
echo "divide $?"
awk 'BEGIN{x = 5 % 0}' 2>/dev/null
echo "modulo $?"
awk -f no-such-prog.awk 2>/dev/null
echo "progfile $?"
awk 'BEGIN{f()}' 2>/dev/null
echo "undefined $?"
awk 2>/dev/null
echo "usage $?"
awk 'BEGIN { print "unterminated }' 2>/dev/null
echo "string $?"
echo 'a' | awk '{print $(-1)}' 2>/dev/null
echo "field $?"
awk 'BEGIN{print "before"; print and(1, -1); print "after"}' 2>/dev/null
echo "bits $?"
awk 'BEGIN{FIELDWIDTHS = "2 x"; print "after"}' 2>/dev/null
echo "widths $?"
awk 'BEGIN{FIELDWIDTHS = "* 2"; print "after"}' 2>/dev/null
echo "star $?"
