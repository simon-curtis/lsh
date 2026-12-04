# verifying a size manifest of files
mkdir dist
printf 'abc' > dist/a; printf 'hello' > dist/b; : > dist/c
for f in dist/*; do printf '%s %d\n' "${f#dist/}" "$(wc -c < "$f")"; done > MANIFEST
cat MANIFEST
echo more >> dist/b; rm dist/c
bad=0
while read -r name size; do
  if [[ ! -f dist/$name ]]; then echo "missing $name"; ((bad++))
  elif (( $(wc -c < "dist/$name") != size )); then echo "changed $name"; ((bad++))
  else echo "ok $name"; fi
done < MANIFEST
echo "bad=$bad"
exit "$bad"
