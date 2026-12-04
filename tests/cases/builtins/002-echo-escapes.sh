# echo -e escapes including \c and numeric forms
echo -e 'a\\b \0101 \x42 C'
echo -e 'stop\chere' more
echo .
echo -e '\q \1'
echo -e "tab\vv\ff" | tr '\v\f' 'VF'
