# /dev/null as source and sink
echo gone > /dev/null
wc -c < /dev/null | tr -d ' '
read -r x < /dev/null; echo $? "[$x]"
command -v echo >/dev/null 2>&1 && echo found
