# needs: file-modes
umask 022
mkdir -m go-rx a
stat -c %a a
mkdir -m =x b
stat -c %a b
mkdir -m u+s c
stat -c %a c
mkdir -m a=rwx w
stat -c %a w
mkdir -m g+w y
stat -c %a y
