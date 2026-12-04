# a redirection on a group or loop covers every command in it
{ echo a; echo b; } > f
for i in 1 2; do echo $i; done >> f
if true; then echo if; fi >> f
case x in x) echo case;; esac >> f
( echo sub ) >> f
i=0; while ((i<1)); do echo while; ((i++)); done >> f
cat f
