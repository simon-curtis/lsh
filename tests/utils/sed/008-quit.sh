seq 10 > f
sed 3q f
sed -n '3{p;q}' f
sed 2Q f
sed '2q5' f
echo "rc=$?"
yes | sed 2q
