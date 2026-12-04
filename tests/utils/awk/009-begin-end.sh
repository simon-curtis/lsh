# BEGIN alone reads no input, END keeps the last record, several BEGIN blocks run in order
awk 'BEGIN{print "only begin"}'
echo "$?"
printf 'a b\nc d e\n' > f
awk 'END{print $0, NF, NR}' f
awk 'BEGIN{printf "1"} BEGIN{printf "2"} END{print "3"} END{print "4"}' f
awk 'BEGIN{getline; print "got " $0}' f
awk 'END{print "end"}' /dev/null
