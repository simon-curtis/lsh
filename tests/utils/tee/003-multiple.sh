printf 'abc\n' | tee a b c | tr a-z A-Z
cat a b c
printf 'more\n' | tee -a a b
cat a
