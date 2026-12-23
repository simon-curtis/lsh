# needs: symlinks
mkdir -p real/sub
touch real/file
ln -s real link
ln -s ../real/sub real/up
ls link/
ls -l real/up | sed 's/.* real/real/'
ls -ld link | cut -c1
ls -ld link/ | cut -c1
ls real/file/ 2>&1
