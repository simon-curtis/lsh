# needs: symlinks
mkdir -p real/sub
touch real/sub/f
ln -s real link
find link | sort
find -L link | sort
find link -follow | sort
find -H link -type f
