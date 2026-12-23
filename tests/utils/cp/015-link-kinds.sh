# needs: symlinks
mkdir -p tree/dir
echo inner > tree/dir/file
echo plain > tree/file
ln -s dir tree/a-link
ln -s file tree/b-link
ln -s later tree/c-link
ln -s ../later tree/dir/up
mkdir gone
ln -s gone made-for-gone
mv made-for-gone tree
rmdir gone
for options in -a -r -dR; do
    cp $options tree "copy$options"
    readlink copy$options/*-link copy$options/dir/up copy$options/made-for-gone
    ls copy$options/a-link/
    cat copy$options/b-link
    mkdir copy$options/gone
    ls -A copy$options/made-for-gone/ && echo listed
done
mkdir alone
cp -P tree/a-link tree/made-for-gone alone
mkdir alone/dir alone/gone
touch alone/dir/one alone/gone/two
ls alone/a-link/ alone/made-for-gone/
ln -s old replaced
cp -P tree/a-link replaced
readlink replaced
