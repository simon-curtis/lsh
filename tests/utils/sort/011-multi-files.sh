printf 'c\na\n' > f
printf 'b\nd\n' > g
sort f g
sort -m g f
printf 'z\n' | sort f - g
sort f nofile
echo "rc=$?"
