# needs: symlinks
mkdir src
printf 'x\n' > src/f
ln -s src top
cp -rH top copy
test -L copy || echo deref
ls copy
cp -rP top copy2
test -L copy2 && echo kept
