# needs: symlinks
mkdir -p d/e
touch -d @2000 d/f
ln -s f d/l
touch -h -d @4000 d/l
touch -d @3000 d/e
ls -F d
ls -p d
ls -R d
ls -t d
