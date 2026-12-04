printf '1\n2\n3\n' > a
printf 'x\ny\n' > b
paste a b
paste -d, a b
paste -s a b
paste -sd, a
paste -d ':,' a b a
