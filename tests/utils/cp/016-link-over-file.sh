# needs: symlinks
for option in -a -d -P -R; do
    printf 'kept\n' > file
    ln -s file link
    cp $option link file
    echo "$option rc=$?"
    cat file
    rm link
done
printf 'one\n' > one
printf 'two\n' > two
ln -s two pointer
cp -a one pointer
echo "rc=$?"
cat pointer two
ln -s two pointer-again
cp one pointer-again
echo "rc=$?"
cat two
ln -s nowhere dangling
cp one dangling
echo "rc=$?"
cp -T one dangling
echo "rc=$?"
cp --remove-destination one dangling
echo "rc=$?"
cat dangling
ls
