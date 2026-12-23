# needs: file-modes
mkdir -m 700 p
stat -c %a p
mkdir -m u=rwx,g=rx,o= q
stat -c %a q
mkdir -p -m 711 r/s
stat -c %a r r/s
umask 022; mkdir t; stat -c %a t
