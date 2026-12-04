# unquoted backslash removes the special meaning of the next character
touch aa ab
echo \$HOME \* \? a\ \ b \\ \" \' \# \; \& \| \( \) \< \>
echo a\
b
ec\
ho joined
x=\~; echo "$x" \~ \{a,b}
