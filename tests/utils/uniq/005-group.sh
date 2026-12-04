printf 'a\na\nb\nc\nc\n' > u
uniq --group u
uniq --group=prepend u
uniq --group=append u
uniq --group=both u
uniq --group -c u 2>&1
echo "rc=$?"
