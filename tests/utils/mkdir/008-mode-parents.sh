umask 022
mkdir -m 755 p
stat -c %a p
mkdir -m u=rwx,go=rx q
stat -c %a q
mkdir -p -m 755 r/s
stat -c %a r r/s
mkdir t
stat -c %a t
