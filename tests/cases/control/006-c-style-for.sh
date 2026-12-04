# the C-style for loop
for ((i=0; i<4; i++)); do printf '%d ' $i; done; echo
for ((i=10, j=0; i>j; i-=3, j+=2)); do echo "$i $j"; done
echo $i
for ((;;)); do break; done; echo $?
for ((k=0;k<2;k++)) { echo brace $k; }
