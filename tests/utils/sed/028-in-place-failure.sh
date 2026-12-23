printf 'one\ntwo\n' > file
sed -i 's//x/' file
echo "rc=$?"
cat file
sed -i 's/one/1/;w missing/out' file
echo "rc=$?"
cat file
sed -i 's/one/1/' missing file
echo "rc=$?"
cat file
sed -i.bak 's/two/2/' file
cat file file.bak
mkdir saved
sed -i'saved/*.old' 's/2/two/' file
cat file saved/file.old
printf 'no end' > first
printf 'second\n' > second
sed -i 's/e/E/' first second
cat first
echo
cat second
mkdir directory
sed -i 's/a/b/' directory
echo "rc=$?"
sed -i 's/a/b/'
echo "rc=$?"
ls
