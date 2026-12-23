# needs: symlinks
mkdir -p tree/sub real
touch real/file
ln -s ../real tree/up
ln -s "$PWD/real" tree/away
cp -a tree copy
readlink copy/up
[ "$(readlink copy/away)" = "$PWD/real" ] && echo same target
cp -P tree/up link
readlink link
cp -rP tree/away/ whole
ls whole
[ -L whole ] || echo directory
