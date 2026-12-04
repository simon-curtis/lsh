# bump a version stored in several project files
set -e
cat > VERSION <<'EOF'
2.9.9
EOF
cat > package.json <<'EOF'
{
  "name": "demo",
  "version": "2.9.9",
  "deps": { "other": "2.9.9" }
}
EOF
printf 'name = demo\nversion = 2.9.9\n' > setup.cfg

bump() {
    local part=$1 major minor patch
    IFS=. read -r major minor patch < VERSION
    case $part in
        major) major=$((major+1)) minor=0 patch=0 ;;
        minor) minor=$((minor+1)) patch=0 ;;
        patch) patch=$((patch+1)) ;;
        *) echo "unknown part: $part" >&2; return 1 ;;
    esac
    local old new="$major.$minor.$patch"
    read -r old < VERSION
    echo "$new" > VERSION
    sed -i "s/^\(  \"version\": \"\)${old//./\\.}\"/\1$new\"/" package.json
    sed -i -e "s/^version = .*/version = $new/" setup.cfg
    echo "$old -> $new"
}

bump patch
bump minor
bump major
bump patch
bump nonsense || echo "rejected ($?)"
echo "--- package.json"
cat package.json
echo "--- setup.cfg"
cat setup.cfg
echo "--- VERSION $(cat VERSION)"
