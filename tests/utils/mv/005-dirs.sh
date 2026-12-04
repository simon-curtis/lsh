mkdir -p s/t
touch s/t/u
mkdir dst
mv s dst/
find dst | sort
mkdir full
touch full/f
mkdir -p dst2/full
touch dst2/full/x
mv full dst2/
echo "rc=$?"
touch plain
mkdir dd
mv dd plain
echo "rc=$?"
