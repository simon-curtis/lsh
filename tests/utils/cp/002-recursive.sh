mkdir -p src/sub
printf '1\n' > src/f
printf '2\n' > src/sub/g
cp src dst
echo "rc=$?"
cp -r src dst
find dst | sort
cat dst/f dst/sub/g
mkdir existing
cp -r src existing
find existing | sort
cp -r src src/sub
echo "rc=$?"
