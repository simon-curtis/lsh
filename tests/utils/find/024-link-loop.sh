# needs: symlinks
exec 2>&1
ln -s loop loop
ln -s two one
ln -s one two
ln -s loop into
find . -printf '%p %y %Y\n' | sort
find . -type l | sort
find . -xtype l | sort
find . -xtype f
echo "rc=$?"
find -L loop -printf '%p %y %Y\n'
echo "rc=$?"
find -H loop one -xtype l
echo "rc=$?"
