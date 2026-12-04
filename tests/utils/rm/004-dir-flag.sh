mkdir e
rm e
echo "rc=$?"
rm -d e
ls
mkdir -p f/g
rm -d f
echo "rc=$?"
rm -r f
ls
