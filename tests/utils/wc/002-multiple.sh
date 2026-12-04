printf 'a b\n' > f
seq 1000 > g
wc f g
wc -l f g
wc -c f g nofile
echo "rc=$?"
wc --total=only f g
wc --total=never f g
wc --total=always f
