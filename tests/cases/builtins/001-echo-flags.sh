# echo -n -e -E
echo -n no-newline; echo .
echo -e 'a\tb\nc'
echo -E 'a\tb'
echo 'default\tliteral'
echo -ne 'x\n'
echo -n -e 'y\tz\n'
echo -
echo -- -n
echo -x -n
