# uninitialised variables are empty strings and zero, and NR, NF and RLENGTH start where gawk starts them
awk 'BEGIN{print x + 0, "[" x "]", length(x), (x == 0), (x == ""), !x}'
awk 'BEGIN{print NR, NF, RSTART, RLENGTH, "[" FILENAME "]"}'
awk 'BEGIN{x++; print x; y = y "s"; print y}'
awk 'BEGIN{arr[1]; print length(arr)}'
awk 'BEGIN{printf "[%s][%d]\n", u, u}'
