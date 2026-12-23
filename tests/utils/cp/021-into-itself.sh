mkdir -p tree/sub
printf 'x\n' > tree/file
cp -r tree tree/sub
echo "rc=$?"
cat tree/file
mv tree tree/sub
echo "rc=$?"
cat tree/file
cp tree/file tree/./file
echo "rc=$?"
cp tree/file tree/sub/../file
echo "rc=$?"
cat tree/file
mkdir one two into
printf '1\n' > one/same
printf '2\n' > two/same
cp one/same two/same into
echo "rc=$?"
cat into/same
mv one/same two/same into
echo "rc=$?"
cat into/same two/same
