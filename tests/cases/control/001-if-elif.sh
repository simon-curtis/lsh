# if, elif and else chains
f() { if [ $1 -lt 0 ]; then echo neg; elif [ $1 -eq 0 ]; then echo zero; elif [ $1 -lt 10 ]; then echo small; else echo big; fi; }
for n in -1 0 5 50; do f $n; done
if false; then echo no; elif false; then echo no; fi
echo $?
