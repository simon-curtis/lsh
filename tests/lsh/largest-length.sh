# a substring may ask for the largest length, which bash fails to allocate
top=9223372036854775807
text=abcdef
echo "${text:2:top}" "[${text:top}]" "[${text: -2:top}]"
