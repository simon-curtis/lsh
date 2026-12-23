echo hi {fd}>file
echo more >&$fd
echo "$? $fd"
cat file
{ echo in; } {other}>file
echo out >&$other
cat file
exec {fd}>&-
exec {other}>&-
echo no >&$fd
echo "closed $?"
unset -v gone
sed -n p {gone}>file </dev/null
echo "[$gone]"
cat {word}<<<text <&$word
echo "[$word]"
shopt -s varredir_close
echo hi {fd}>file
echo more >&$fd
echo "$?"
shopt -u varredir_close
{ exec 3>&1; } >file
echo three >&3
cat file
{ : {fd}>&1; } >file
echo copied >&$fd
cat file
