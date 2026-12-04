yes abc | head -c 300000 > big
cat big big | head -n 2

cat big | wc -c
