# needs: symlinks
mkdir real empty
echo x > file
ln -s real link
ln -s empty void
ln -s file plain
rm link/ 2>&1
rm -f link/ 2>&1
rm -d void/ 2>&1
rm -r void/ 2>&1
rm file/ 2>&1
rm plain/ 2>&1
rm -f file/ plain/ 2>&1
echo "rc=$?"
ls
rm -d void
rm -r link
ls
