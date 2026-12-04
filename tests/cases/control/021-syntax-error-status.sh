# a syntax error in a sourced file fails without ending the caller
printf 'echo first\nif then fi\n' > bad.sh
( . ./bad.sh ) 2>/dev/null
[ $? -ne 0 ] && echo failed
echo continued
