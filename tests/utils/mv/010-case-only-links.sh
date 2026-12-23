# needs: symlinks
mkdir dir
echo text > dir/file
ln -s dir folder
ln -s dir/file plain
ln -s nowhere dangling
mv folder Folder
mv -T plain Plain
mv dangling Dangling
for link in Folder Plain Dangling; do
    ls | grep -x "$link"
    readlink "$link"
done
ls | wc -l
cat Folder/file Plain
