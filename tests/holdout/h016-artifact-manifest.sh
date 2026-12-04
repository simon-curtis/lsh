# collect artifacts and write a sorted manifest with sizes
set -euo pipefail
mkdir -p out/{bin,lib,share/doc}
printf 'AAAA' > out/bin/tool
printf 'BB\n' > out/bin/tool-helper
printf 'library-bytes\n' > out/lib/libx.a
printf 'doc\n' > "out/share/doc/Read Me.txt"
printf 'junk' > out/lib/libx.tmp

find out -name '*.tmp' -exec rm {} +
manifest=manifest.txt
: > "$manifest"
total=0
find out -type f | sort > list
while IFS= read -r f; do
    bytes=$(wc -c < "$f" | tr -d ' ')
    printf '%s %s\n' "$bytes" "${f#out/}" >> "$manifest"
    total=$((total + bytes))
done < list

cat "$manifest"
echo "total=$total files=$(wc -l < list | tr -d ' ')"
echo "largest: $(sort -k1,1nr "$manifest" | sed -n '1p')"
cut -d' ' -f2- "$manifest" | sed 's|/.*||' | uniq -c | sed 's/^ *//'
