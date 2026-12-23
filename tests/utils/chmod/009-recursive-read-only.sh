mkdir -p d/e
touch d/f d/e/g
chmod -R a-w d
stat -c '%a %n' d/f d/e/g
chmod -R u+w d
stat -c '%a %n' d d/f d/e d/e/g
chmod -v 444 d/f
