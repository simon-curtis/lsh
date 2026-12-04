printf 'x\n' | tee - 
printf 'y\n' | tee --append f
printf 'z\n' | tee -a f >/dev/null
cat f
printf 'i\n' | tee -i f2
cat f2
