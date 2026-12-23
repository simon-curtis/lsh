# needs: file-modes
mkdir -p d/e
touch d/f
chmod -R u=rwx,go= d
stat -c '%a %n' d d/e d/f
chmod -R go+rX d
stat -c '%a %n' d d/e d/f
