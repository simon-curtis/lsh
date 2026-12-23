# needs: file-modes
mkdir -p d/e
touch d/f d/e/g
chmod -R 700 d
stat -c '%a %n' d d/f d/e d/e/g
chmod -R a+rX d
stat -c '%a %n' d d/f d/e d/e/g
chmod -v 600 d/f
