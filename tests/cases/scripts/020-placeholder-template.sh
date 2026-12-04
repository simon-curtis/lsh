# replacing {{name}} placeholders
declare -A vars=([name]=app [ver]=1.2 [path]=/opt/a/b [amp]='x&y')
cat > tpl <<'EOF'
name: {{name}}-{{ver}}
path: {{path}}
amp: {{amp}}
again: {{name}} {{missing}}
EOF
shopt -u patsub_replacement 2>/dev/null
while IFS= read -r line; do
  for k in "${!vars[@]}"; do line=${line//"{{$k}}"/${vars[$k]}}; done
  printf '%s\n' "$line"
done < tpl
