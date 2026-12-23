# needs: symlinks
mkdir -p t/a
printf 'hi\n' > t/a/x
ln -s a/x t/link
find t -type f
find t -type l
find t -type f,l | sort
find t -xtype f | sort
