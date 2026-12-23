# a link in place of a copy replaces a file only when asked to
# needs: symlinks
echo data > file
for name in soft hard gone; do echo old > $name; done
cp -s file soft 2> /dev/null; echo "$? $(cat soft)"
cp -l file soft 2> /dev/null; echo "$? $(cat soft)"
cp -sf file soft; echo "$? $(cat soft) $(readlink soft)"
cp -lf file hard; echo "$? $(cat hard)"
cp -s --remove-destination file gone; echo "$? $(readlink gone)"
cp -P gone other; cp -P gone other; echo "$? $(readlink other)"
mkdir dir; cp -s file dir 2>&1; echo "$?"
cp -s "$PWD/file" dir; echo "$? $(cat dir/file)"
cp -s file ./dir/../here; echo "$? $(cat here)"
ls -A . dir
