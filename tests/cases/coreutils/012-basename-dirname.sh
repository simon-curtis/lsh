# basename and dirname
for p in /a/b/c.txt a/b/ file / .; do
  echo "$(basename "$p") $(dirname "$p")"
done
basename /x/y.tar.gz .gz
basename -s .c dir/m.c
