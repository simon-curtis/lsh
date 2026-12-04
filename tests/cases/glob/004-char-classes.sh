# POSIX character classes
touch a B 3 _ 'x y' .h
echo [[:lower:]]
echo [[:upper:]]
echo [[:digit:]]
echo [[:alpha:]]
echo [![:alnum:]]
printf '<%s>\n' *[[:space:]]*
echo [[:punct:][:digit:]]
