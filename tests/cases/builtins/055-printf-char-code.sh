# a leading quote makes a numeric argument the code of the next character
printf '%d %d %x %o\n' "' " "'a" '"b' "'0"
printf '%d\n' "'"
