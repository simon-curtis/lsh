# needs: symlinks
mkdir -p d kept
touch kept/file
ln -s /nonexistent d/dangling
ln -s ../kept d/link
rm -r d
echo "rc=$?"
ls . kept
