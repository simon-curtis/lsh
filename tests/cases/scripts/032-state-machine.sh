# parsing sections of a document with a state variable
cat > doc.md <<'EOF'
# Title
intro
```sh
echo one
# not a heading
```
## Two
```
x
```
EOF
in_code=0 blocks=0
while IFS= read -r line; do
  if [[ $line == '```'* ]]; then
    (( in_code = !in_code ))
    (( in_code && ++blocks )) && echo "block $blocks lang=${line:3}"
    continue
  fi
  if ((in_code)); then echo "  | $line"
  elif [[ $line =~ ^(#+)\ (.*) ]]; then echo "h${#BASH_REMATCH[1]} ${BASH_REMATCH[2]}"
  fi
done < doc.md
echo "$blocks blocks"
