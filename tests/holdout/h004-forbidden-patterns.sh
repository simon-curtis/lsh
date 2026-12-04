# pre-commit hook: scan staged files for forbidden tokens and report locations
set -u
mkdir -p app
cat > app/a.js <<'EOF'
const x = 1;
console.log(x);
debugger;
EOF
cat > app/b.js <<'EOF'
// TODO remove
const password = "hunter2";
EOF
echo 'export default 1;' > app/c.js
printf '%s\n' app/a.js app/b.js app/c.js > staged

declare -A rules=(
    [debugger]='^[[:space:]]*debugger'
    [console]='console\.log'
    [secret]='password[[:space:]]*='
    [todo]='TODO|FIXME'
)
declare -A hits=()
names=$(printf '%s\n' "${!rules[@]}" | sort)

for name in $names; do
    while IFS= read -r f; do
        out=$(grep -nE "${rules[$name]}" "$f") || continue
        while IFS=: read -r num text; do
            echo "$name: $f:$num: $text"
            hits[$name]=$(( ${hits[$name]:-0} + 1 ))
        done <<< "$out"
    done < staged
done

echo "--- summary"
for name in $names; do
    echo "$name=${hits[$name]:-0}"
done
if [[ -n ${hits[secret]-} ]]; then
    echo "refusing commit"
    exit 1
fi
