touch f
mkdir f
echo "rc=$?"
mkdir -p f/g
echo "rc=$?"
mkdir
echo "rc=$?"
mkdir -p ./a//b/./c
ls -R a
