# next, nextfile, exit with a status, and exit inside END
printf '1\n2\n3\n' > f
printf 'p\nq\n' > g
awk '$1 == 2 {next} {print}' f
awk '{print FILENAME, $0; nextfile}' f g
awk '{print; if (NR == 2) exit} END{print "end ran"}' f
awk 'BEGIN{exit 3} END{print "end after begin exit"}'
echo "status $?"
awk '{exit 5}' f
echo "status $?"
awk 'END{exit 7; print "not reached"}' f
echo "status $?"
awk 'BEGIN{exit} END{print "end"}'
echo "status $?"
awk 'function f() { next } {if ($1 == 1) f(); print}' f
