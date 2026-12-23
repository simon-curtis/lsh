mkdir -p t/a t/empty
printf 'hi\n' > t/a/x
find t -type d | sort
find t -type f
find t -type l
find t -type f,l
find t -xtype f
find t -type q 2>&1
echo "rc=$?"
