mkdir a
mkdir a
echo "rc=$?"
mkdir -p a/b/c
ls -R a
mkdir -p a/b/c
echo "rc=$?"
mkdir x/y
echo "rc=$?"
mkdir -v v1 v2
