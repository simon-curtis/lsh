# pre-commit hook: lint a simulated staged-file list by extension
set -eu
mkdir -p src docs
printf 'int main() {}\n' > src/main.c
printf 'echo hi\t\n' > src/run.sh
printf '# Title\n\nbody  \n' > docs/readme.md
printf 'x=1\n' > "src/my config.ini"
cat > staged.txt <<'EOF'
src/main.c
src/run.sh
docs/readme.md
src/my config.ini
src/deleted.c
EOF

failures=0
checked=0
while IFS= read -r file; do
    if [[ ! -f $file ]]; then
        echo "skip (deleted): $file"
        continue
    fi
    checked=$((checked + 1))
    case $file in
        *.c|*.h) kind=c ;;
        *.sh)    kind=shell ;;
        *.md)    kind=docs ;;
        *)       kind=other ;;
    esac
    if grep -q '[[:space:]]$' "$file"; then
        echo "FAIL [$kind] trailing whitespace: $file"
        (( failures++ )) || true
    else
        echo "ok   [$kind] $file"
    fi
done < staged.txt

echo "checked=$checked failures=$failures"
[ "$failures" -eq 0 ] || exit 1
echo "commit allowed"
