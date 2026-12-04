shopt -s lastpipe
echo hello | read word
echo "word=$word"
printf '%s\n' a b c | while read x; do last=$x; done
echo "last=$last"
shopt -u lastpipe
echo again | read other
echo "other=$other"
