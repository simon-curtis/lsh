exec 2>&1
export LC_ALL=C
touch a
rm ''
echo "rc=$?"
rm -r '' a
echo "rc=$?"
rm -rf ''
echo "rc=$?"
rm --preserve-root=some a
echo "rc=$?"
mkdir -p d/e
rm -r --preserve-root=all --one-file-system d
echo "rc=$?"
ls
