printf 'a\na\nb\nc\nc\nc\nd\n' > u
uniq --all-repeated=separate u
uniq --all-repeated=prepend u
uniq -D u
uniq --all-repeated=sep u
uniq --group=b u
uniq --all-repeated=bad u 2>&1
echo "rc=$?"
