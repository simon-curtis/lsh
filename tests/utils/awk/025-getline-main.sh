# getline and getline var from the main input, and how they change NR, FNR and NF
printf '1 a\n2 b\n3 c\n4 d\n' > f
awk 'NR == 1 {getline; print "now", $0, NR, FNR}' f
awk '{getline line; print $0 "|" line "|" NR}' f
awk 'BEGIN{while ((getline line) > 0) n++; print n, NR}' f
awk '{r = getline; print r, $2}' f
awk 'BEGIN{while (getline > 0) s = s $1; print s, NF}' f
