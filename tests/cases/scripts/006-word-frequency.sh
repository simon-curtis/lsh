# a word frequency pipeline
cat > text <<'EOF'
The cat sat on the mat. The dog sat!
A cat, a dog, and THE mat.
EOF
tr 'A-Z' 'a-z' < text | tr -cs 'a-z' '\n' | grep -v '^$' | sort | uniq -c | sort -k1,1nr -k2 | head -n 4 |
  while read -r count word; do printf '%s:%d\n' "$word" "$count"; done
