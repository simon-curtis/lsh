# print and printf into files with > and >>, and close before reading them back
awk 'BEGIN{print "one" > "out"; print "two" > "out"; close("out"); while ((getline l < "out") > 0) print "got", l}'
cat out
awk 'BEGIN{print "three" >> "out"; printf "%s\n", "four" >> "out"}'
cat out
printf 'a 1\nb 2\na 3\n' | awk '{print $2 > ($1 ".txt")}'
cat a.txt b.txt
awk 'BEGIN{print "to stdout" > "/dev/stdout"}'
awk 'BEGIN{print "to stderr" > "/dev/stderr"}' 2>&1
awk 'BEGIN{print "x" > "out"; print close("out"), close("out")}'
