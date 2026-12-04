printf 'a1b1c1' | tac -s 1
echo
printf '1a1b1c' | tac -b -s 1
echo
printf 'x--y--z' | tac -s --
echo
printf 'p\nq\n' | tac - 
tac nofile
echo "rc=$?"
