# needs: symlinks
mkdir -p Dir/sub
echo kept > Dir/foo
cd Dir
ln -sf foo ../DIR/foo 2> /dev/null; echo $?
ln -f foo ../dir/foo 2> /dev/null; echo $?
ln -sf foo FOO 2> /dev/null; echo $?
cat foo
cd ..
cp -r Dir DIR/sub/copy 2> /dev/null; echo $?
ls Dir Dir/sub
