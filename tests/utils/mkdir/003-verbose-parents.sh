mkdir -pv a/b/c
mkdir -pv a/b/c
mkdir -v x
mkdir -m a=rwx w
stat -c %a w
mkdir -m g+w y
stat -c %a y
mkdir -m bogus z 2>&1
echo "rc=$?"
