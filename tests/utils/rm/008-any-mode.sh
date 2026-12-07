mkdir -m =x unlistable
mkdir -m 555 unwritable
touch readonly
chmod 444 readonly
rm -rf unlistable unwritable readonly
echo "rc=$?"
mkdir -p locked/in
chmod 0 locked
rm -rf locked
echo "rc=$?"
chmod 755 locked
ls
