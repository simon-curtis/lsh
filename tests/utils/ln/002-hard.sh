printf 'x\n' > a
ln a b
cat b
stat -c %h a
ln a b
echo "rc=$?"
ln nofile c
echo "rc=$?"
mkdir dir
ln a dir
ls dir
