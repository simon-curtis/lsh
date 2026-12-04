# compound commands on both sides of a pipe
for i in 3 1 2; do echo $i; done | sort | while read -r x; do printf '%s;' $x; done; echo
{ echo b; echo a; } | { sort; echo done; }
if true; then echo from-if; fi | tr a-z A-Z
( echo sub ) | ( read -r s; echo "got $s" )
case y in y) echo case;; esac | cat
