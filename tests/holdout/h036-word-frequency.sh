# word frequency table from a text document
cat > text.txt <<'EOF'
The quick brown fox jumps over the lazy dog.
The dog sleeps; the fox does not!
"Quick," said THE dog's owner, "the fox is back."
EOF

tr 'A-Z' 'a-z' < text.txt |
    tr -cs 'a-z' '\n' |
    grep -v '^$' |
    sort |
    uniq -c |
    sort -k1,1nr -k2,2 > freq

head -n 5 freq | while read -r count word; do
    printf '%-6s %s\n' "$word" "$count"
done

echo "distinct: $(wc -l < freq | tr -d ' ')"
total=0
while read -r c _; do total=$((total+c)); done < freq
echo "total: $total"
echo "once: $(grep -cE '^ *1 ' freq)"
longest=
while read -r _ w; do
    (( ${#w} > ${#longest} )) && longest=$w
done < freq
echo "longest: $longest"
nl -ba text.txt | tr '\t' ':' | sed 's/^ *//' | cut -c1-20
rev <<< "$longest"
wc -w < text.txt | tr -d ' '
