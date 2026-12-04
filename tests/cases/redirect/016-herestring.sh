# <<< supplies the word plus a newline without splitting it
x='a   b *'
cat <<< $x
cat <<< "$x"
cat <<< ''| wc -l | tr -d ' '
read -r a b <<< "one two three"; echo "$b"
tr a-z A-Z <<< word$'\n'more
