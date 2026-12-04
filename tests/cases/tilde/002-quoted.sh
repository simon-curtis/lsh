# a quoted or mid-word tilde stays literal
echo "~" '~' \~ a~ x/~ "~/y"
v='~'; echo $v
x=a=~; echo "${x#a=}" | grep -c /
echo "$v" \~/z
