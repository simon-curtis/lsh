# read -d uses another delimiter, including NUL
read -r -d : a <<< 'one:two'
echo "$a"
printf 'x y\0z\n\0' | while IFS= read -r -d '' item; do printf '<%s>\n' "$item"; done
read -r -d '' all <<'EOF'
l1
l2
EOF
echo "status=$?"
echo "$all"
