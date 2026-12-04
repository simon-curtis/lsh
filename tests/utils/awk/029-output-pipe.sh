# print into a command, close returning its status, system and fflush
awk 'BEGIN{print "b" | "sort"; print "a" | "sort"; close("sort"); print "after"}'
awk 'BEGIN{print "x" | "cat; exit 4"; print close("cat; exit 4")}'
awk 'BEGIN{printf "line\n" | "wc -l"; close("wc -l")}'
awk 'BEGIN{print "before"; r = system("echo inside; exit 2"); print "status", r}'
awk 'BEGIN{printf "a"; fflush(); system("printf b"); print "c"}'
awk 'BEGIN{print system("true"), system("false")}'
printf '3\n1\n2\n' | awk '{print | "sort -n"} END{close("sort -n"); print "done"}'
