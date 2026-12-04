# output written to commands appears where gawk puts it: at close, or at exit before standard output
awk 'BEGIN { print "x" | "cat"; print "y" }'
awk 'BEGIN { print "x" | "cat"; print "y"; close("cat"); print "z" }'
awk 'BEGIN { print "x" | "sort"; system(""); print "y" }'
printf 'a\nb\n' | awk '{ print $0 | "cat" } END { print "end" }'
awk 'BEGIN { print "e" | "cat 1>&2"; print "o" }' 2>&1
awk 'BEGIN { print "first" > "/dev/stderr"; print "second" }' 2>&1
