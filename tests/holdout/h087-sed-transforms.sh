# a series of sed edits on a changelog
cat > CHANGELOG <<'EOF'
## Unreleased
- added: thing one (#12)
- fixed: crash   (#15)

## 1.0.0
- initial release
EOF
sed 's/^## Unreleased$/## 1.1.0/' CHANGELOG
echo "== refs"
sed -n 's/.*(#\([0-9]\+\)).*/\1/p' CHANGELOG | paste -sd, -
sed -nE 's/^- ([a-z]+): (.*[^ ]) +\(#([0-9]+)\)$/#\3 [\1] \2/p' CHANGELOG
echo "== section"
sed -n '/^## Unreleased/,/^$/{/^-/p}' CHANGELOG
echo "== ranges"
sed '2,3d' CHANGELOG
sed -n '$p' CHANGELOG
sed -n '1{p;q}' CHANGELOG
echo "== edits"
sed '/^$/d; s/  */ /g' CHANGELOG
sed '1i\
# Changelog' CHANGELOG | head -n 2
sed '/1\.0\.0/a\
- tagged' CHANGELOG | tail -n 3
sed 'y/abc/ABC/' CHANGELOG | tail -n 1
sed '=' CHANGELOG | sed 'N;s/\n/: /' | head -n 3
version=1.1.0 path=a/b
sed "s|Unreleased|$version ($path)|" CHANGELOG | head -n 1
sed -i.bak 's/added/new/' CHANGELOG
diff -q CHANGELOG CHANGELOG.bak >/dev/null || echo "differs from backup"
grep -c '^- ' CHANGELOG CHANGELOG.bak
