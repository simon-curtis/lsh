# needs: symlinks
mkdir -p real/sub tree
touch real/sub/file
ln -s ../real/sub tree/up
ln -s real link
find . -lname '*/sub' | sort
find . -lname 'real'
find link/ -printf '%p %y %l|\n' | sort
find -L tree -mindepth 1 -maxdepth 1 -delete 2> /dev/null
echo "rc=$?"
ls tree
find tree -delete
find real | sort
