seq 1 200 > big1
seq 1 200 | awk 'NR%7==0{print "x"} {print}' | sed -e '/^5[0-9]$/d' -e 's/^1[0-9]0$/changed/' > big2
diff big1 big2
echo "rc=$?"
diff -u --label a --label b big1 big2 | head -40
