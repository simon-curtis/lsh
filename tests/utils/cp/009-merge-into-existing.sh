# copying a directory into one that holds a directory of that name merges them
mkdir -p a/x b/x
touch a/x/new b/x/keep
cp -r a/x b/
echo "rc=$?"
ls b/x
cp -r a/. b/x
ls b/x
