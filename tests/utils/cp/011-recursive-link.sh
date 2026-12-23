# needs: symlinks
mkdir src
printf '1\n' > src/f
ln -s f src/link
cp -r src dst
find dst | sort
readlink dst/link
mkdir existing
cp -r src existing
find existing | sort
readlink existing/src/link
