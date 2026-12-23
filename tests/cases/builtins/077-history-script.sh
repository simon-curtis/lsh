history -s one two; history -s 'three  x'; history; echo "rc $?"
history 1; history 9; echo "rc $?"; history -w h; cat h
history -a h; echo "rc $?"; cat h; history -s four; history -a h; echo a; cat h; history -a h; cat h
printf 'f1\nf2\n' > g; history -r g; history; history -n g; history | tail -2
history -d 2; echo "rc $?"; history; history -d -1; history; history -d 99; echo "rc $?"; history -d 2-3; history
history -c; history; history -w h; wc -c h; history -z; echo "rc $?"; history x; echo "rc $?"; history 1 2; echo "rc $?"
history -s; history; echo "rc $?"; history -s ''; history; history -d; echo "rc $?"; history -d x; echo "rc $?"
history -r missing; echo "rc $?"; history -w nodir/x; echo "rc $?"; history -anr x; echo "rc $?"
HISTFILE=hf; history -s q; history -w; cat hf; history -s r; history -a; cat hf; history -c; history -r; history
