# regex and expression patterns, negation and combinations, actions without patterns
printf 'apple 3\nbanana 7\ncherry 12\ndate 7\n' > f
awk '/an/' f
awk '!/an/' f
awk '$2 > 5' f
awk '$2 == 7 {print $1}' f
awk '/e/ && $2 < 10 {print $1}' f
awk '/^a/ || /y$/' f
awk 'NR == 2, NR == 3 {print NR}' f
awk '$1 ~ /^b/ {print "b:", $1} $1 !~ /a/ {print "no a:", $1}' f
awk 'length($1) > 5' f
awk '1' f | head -n 1
awk '0' f
awk '$2' f
