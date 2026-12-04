# CDPATH is searched and the new directory is printed
mkdir -p base/proj
CDPATH="$PWD/base"
out=$(cd proj && pwd)
echo "${out//"$HOME"/H}"
