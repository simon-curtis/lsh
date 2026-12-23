# needs: symlinks
mkdir real
ln -s real link
rmdir link
echo "rc=$?"
ls
