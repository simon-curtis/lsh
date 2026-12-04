# arrays: in, delete, SUBSEP keys, length of an array, and elements made by reference
awk 'BEGIN{a["x"] = 1; a["y"] = 2; print ("x" in a), ("z" in a), length(a); delete a["x"]; print ("x" in a), length(a)}'
awk 'BEGIN{a[1, 2] = "v"; for (k in a) {split(k, p, SUBSEP); print p[1], p[2]}; print ((1, 2) in a), ((2, 1) in a)}'
awk 'BEGIN{if (a["new"] == "") print length(a)}'
awk 'BEGIN{a[1]; a[2]; delete a; print length(a)}'
awk 'BEGIN{a["01"] = "s"; a[1] = "n"; print a["01"], a[1], length(a)}'
awk 'BEGIN{SUBSEP = ":"; a["p", "q"] = 1; for (k in a) print k}'
printf 'b 2\na 1\nb 3\n' | awk '{sum[$1] += $2} END{for (k in sum) print k, sum[k]}' | sort
printf 'x\ny\nx\nx\n' | awk '!seen[$0]++'
awk 'BEGIN{n = split("c a b", arr); for (i = n; i >= 1; i--) printf "%s ", arr[i]; print ""}'
