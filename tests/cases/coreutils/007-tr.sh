# tr translate, delete and squeeze
echo 'Hello World  123' | tr a-z A-Z
echo 'Hello World  123' | tr -d '0-9'
echo 'Hello World  123' | tr -s ' '
echo 'Hello World  123' | tr -cd '[:alpha:]'; echo
echo 'a,b,c' | tr , '\n'
echo 'MiXeD' | tr '[:upper:]' '[:lower:]'
