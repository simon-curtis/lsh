# paste joins files and serialises lines
seq 3 > a; printf 'x\ny\n' > b
paste a b
paste -d, a b
paste -sd+ a
echo $(( $(paste -sd+ a) ))
seq 4 | paste - -
