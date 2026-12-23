# needs: symlinks
exec 2>&1
mkdir d
touch f
ln -s f file
ln -s d dir
ln -s file chain
ln -s nowhere dangling
ln -s dangling further
ln -s f/x through
find . -printf '%p %y %Y\n' | sort
find dangling -printf '[%5Y][%-5Y][%y]\n'
for type in f d l f,l; do
    echo "$type:"
    find . -type $type | sort
    find . -xtype $type | sort
    find . ! -xtype $type | sort
done
rm through
for follow in -L -H; do
    echo "$follow:"
    find $follow . -printf '%p %y %Y\n' | sort
    find $follow file dir chain dangling further -maxdepth 0 -printf '%p %y %Y\n'
    find $follow . -type l | sort
    find $follow . -xtype l | sort
    find $follow . -xtype f | sort
done
find dangling file -follow -printf '%p %y %Y\n'
find -L nofile
echo "rc=$?"
