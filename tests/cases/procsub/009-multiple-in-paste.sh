# several substitutions on one command line
paste -d= <(printf 'a\nb\n') <(printf '1\n2\n')
comm -12 <(seq 3) <(seq 2 4)
cat < <(echo stdin) 
echo status=$?
