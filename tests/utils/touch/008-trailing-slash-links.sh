# needs: symlinks
echo kept > file
ln -s file link
ln -s nowhere dangling
for name in new/ link/ dangling/; do
    ln -s file "$name" 2> /dev/null || echo "ln -s refused $name"
    ln -sf file "$name" 2> /dev/null || echo "ln -sf refused $name"
    cp -P link "$name" 2> /dev/null || echo "cp -P refused $name"
    touch "$name" 2> /dev/null || echo "touch refused $name"
    cp --remove-destination file "$name" 2> /dev/null || echo "cp refused $name"
done
echo *
readlink link dangling
cat file
