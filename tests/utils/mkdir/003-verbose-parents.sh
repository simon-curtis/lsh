mkdir -pv a/b/c
mkdir -pv a/b/c
mkdir -v x
mkdir -m bogus z 2>&1
echo "rc=$?"
ls
