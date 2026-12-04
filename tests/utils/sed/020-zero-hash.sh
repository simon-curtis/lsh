printf 'a\0b\0' | sed -z 's/^/>/' | od -c
printf 'x\ny\n' > f
sed '#n
p' f
sed -n '/x/p # comment' f
