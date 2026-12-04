# extract fields from simple JSON with sed and grep
cat > pkg.json <<'EOF'
{
  "name": "@scope/thing",
  "version": "4.5.6-rc.2",
  "private": true,
  "scripts": {
    "build": "tsc -p .",
    "test": "node --test"
  },
  "files": ["dist", "bin"]
}
EOF
field() {
    sed -n "s/^[[:space:]]*\"$1\":[[:space:]]*\"\{0,1\}\([^\",]*\)\"\{0,1\},\{0,1\}\$/\1/p" pkg.json
}
name=$(field name)
version=$(field version)
echo "name=$name version=$version private=$(field private)"
echo "scope=${name%%/*} short=${name#*/}"
core=${version%%-*} pre=${version#*-}
IFS=. read -r maj min pat <<< "$core"
echo "major=$maj minor=$min patch=$pat pre=$pre"
echo "scripts:"
sed -n '/"scripts"/,/}/p' pkg.json | grep -o '"[a-z]*": "[^"]*"' |
    while IFS= read -r line; do
        line=${line//\"/}
        printf '  %-6s %s\n' "${line%%:*}" "${line#*: }"
    done
files=$(grep '"files"' pkg.json | sed 's/.*\[//; s/\].*//' | tr -d '" ')
IFS=, read -ra list <<< "$files"
for f in "${list[@]}"; do mkdir -p "$f"; done
ls -d dist bin
[[ $(field missing) ]] || echo "no such field"
case $version in
    *-rc.*) echo "release candidate ${version##*.}" ;;
    *) echo final ;;
esac
