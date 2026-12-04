# render {{placeholders}} from a values file into a template
cat > values <<'EOF'
name=Widget Service
owner=team/platform
port=8080
amp=A&B \ C
EOF
cat > service.tpl <<'EOF'
# {{name}}
owner: {{owner}}
listen: 0.0.0.0:{{port}}
note: {{amp}}
twice: {{port}}-{{port}}
missing: {{unknown}}
not a placeholder: { {name} }
EOF

declare -A v
while IFS='=' read -r key value; do
    v[$key]=$value
done < values

missing=0
render() {
    local line key
    while IFS= read -r line; do
        while [[ $line =~ \{\{([a-z]+)\}\} ]]; do
            key=${BASH_REMATCH[1]}
            if [[ -v v[$key] ]]; then
                line=${line//"{{$key}}"/"${v[$key]}"}
            else
                line=${line//"{{$key}}"/<$key?>}
                missing=$((missing+1))
            fi
        done
        printf '%s\n' "$line"
    done
}

render < service.tpl > service.conf
cat service.conf
echo "missing=$missing"
render <<< 'inline {{name}} on {{port}}'
[ "$missing" -eq 0 ]
