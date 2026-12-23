# needs: symlinks
mkdir real empty
echo x > file
ln -s real link
ln -s empty void
ln -s nowhere dangling
ln -s file plain
for name in link link/ void void/ dangling dangling/ plain plain/ file file/; do
    rmdir "$name" 2>&1
    echo "rc=$?"
done
rmdir -v --ignore-fail-on-non-empty void 2>&1
mkdir empty/sub
rmdir -p void/sub 2>&1
ls
