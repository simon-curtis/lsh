mkdir -p d/e/f
touch d/1 d/e/2 d/e/f/3
ln -s /nonexistent d/link
rm -r d
ls
mkdir -p x/y
rm -rf x nothere
echo "rc=$?"
ls
rm -rv . 2>/dev/null
echo "rc=$?"
