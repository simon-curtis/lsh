# > inside print redirects unless parenthesised, and grouped print lists
awk 'BEGIN{print (2 > 1), (1 > 2)}'
awk 'BEGIN{print 2 > "gt"; close("gt"); getline l < "gt"; print "file:", l}'
awk 'BEGIN{print("a", "b") > "/dev/stdout"}'
awk 'BEGIN{OFS = "-"; print ("a")("b"), "c"}'
awk 'BEGIN{x = "con" "cat"; print x, 1 " " 2, 1 2}'
awk 'BEGIN{print -1 " " -2}'
awk 'BEGIN{a = 1; b = 2; print a" "b; print a""b}'
echo 'x' | awk '{print $1"y"}'
