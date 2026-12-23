# needs: symlinks
touch -d @1000 t
ln -s t l
touch -h -d @2000 l
stat -c %Y t
stat -c %Y l
touch -d @3000 l
stat -c %Y t
