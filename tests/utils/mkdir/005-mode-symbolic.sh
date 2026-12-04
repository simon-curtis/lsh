umask 022
mkdir -m go-rx a
stat -c %a a
mkdir -m =x b
stat -c %a b
mkdir -m u+s c
stat -c %a c
