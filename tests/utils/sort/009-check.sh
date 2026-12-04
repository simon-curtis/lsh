printf 'a\nb\nb\n' > s
printf 'b\na\n' > u
sort -c s
echo "rc=$?"
sort -c u
echo "rc=$?"
sort -cu s
echo "rc=$?"
sort -C u
echo "rc=$?"
