# an option of bash that lsh lacks stops the shell where ignoring it would run the wrong commands
name=${BASH##*/}
name=${name%.exe}
for option in -r --restricted -D +D --dump-strings --dump-po-strings --pretty-print; do
    "$BASH" "$option" -c 'echo ran' 2>&1 | sed "s|^$name:|lsh:|"
    echo "status ${PIPESTATUS[0]}"
done
"$BASH" +r -c 'echo ran'
"$BASH" --version
"$BASH" --bogus 2>&1 | sed "s|$name|lsh|g"
"$BASH" --help | sed "s|$name|lsh|g"
