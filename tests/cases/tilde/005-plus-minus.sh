# ~+ is PWD and ~- is OLDPWD
mkdir d
cd d
[ ~+ = "$PWD" ] && echo plus
[ ~- = "$HOME" ] && echo minus
