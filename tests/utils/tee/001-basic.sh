printf 'a\nb\n' | tee out1 out2
cat out1 out2
printf 'c\n' | tee -a out1 > /dev/null
cat out1
