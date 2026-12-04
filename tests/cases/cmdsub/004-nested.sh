# substitutions nest
echo $(echo a $(echo b $(echo c)))
echo "$(basename "$(dirname "$(echo "/x/y z/file")")")"
echo `echo a \`echo b\``
echo "$(echo "$(echo "a  b")")"
