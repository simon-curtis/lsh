mkdir -p t/a t/empty
printf 'hi\n' > t/a/x
ln -s a/x t/link
find t -type d | sort
find t -type f
find t -type l
find t -type f,l | sort
find t -xtype f | sort
find t -type q 2>&1
echo "rc=$?"
