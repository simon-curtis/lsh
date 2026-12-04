# getline from a file, reading to its end, closing it and reading it again
printf 'x\ny\nz\n' > data
awk 'BEGIN{while ((getline line < "data") > 0) print "read", line; print NR}'
awk 'BEGIN{getline < "data"; print $0, NF, NR; getline < "data"; print $0}'
awk 'BEGIN{getline a < "data"; close("data"); getline b < "data"; print a, b}'
awk 'BEGIN{print (getline line < "missing-file")}'
echo in | awk '{getline x < "data"; print $0, x}'
awk 'BEGIN{f = "da" "ta"; while ((getline l < f) > 0) n++; print n}'
