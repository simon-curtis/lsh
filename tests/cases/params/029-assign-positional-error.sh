# := cannot assign to a positional parameter
( echo ${1:=x} ) 2>/dev/null
[ $? -ne 0 ] && echo rejected
set -- have
echo ${1:=x}
