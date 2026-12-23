exec 2>&1
mkdir d
touch f d/x
rm ''
rm -r ''
echo "rc=$?"
rm -rf ''
echo "rc=$?"
rm -rf '' f
ls
