# {name}> allocates a descriptor, {name}>&- closes the one the variable holds, and array elements work too
exec {fd}>out.txt
echo one >&"$fd"
exec {fd}>&-
echo two >&"$fd" 2>/dev/null || echo closed
cat out.txt
arr=(x y)
exec {arr[1]}>more.txt
echo three >&"${arr[1]}"
exec {arr[1]}>&-
cat more.txt
