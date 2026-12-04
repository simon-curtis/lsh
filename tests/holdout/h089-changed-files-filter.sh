# decide which CI jobs to run from a list of changed paths
cat > changed.txt <<'EOF'
src/api/handler.go
src/api/handler_test.go
web/app/index.tsx
docs/intro.md
README.md
.github/workflows/ci.yml
scripts/release.sh
EOF
shopt -s extglob
declare -A run
while IFS= read -r path; do
    case $path in
        src/*_test.go) run[unit]=1 ;;
        src/*.go) run[unit]=1; run[build]=1 ;;
        web/*.@(ts|tsx|js)) run[web]=1 ;;
        *.md|docs/*) run[docs]=1 ;;
        .github/*) run[all]=1 ;;
        *) echo "unmatched: $path" ;;
    esac
done < changed.txt
echo "jobs: $(printf '%s\n' "${!run[@]}" | sort | paste -sd, -)"

[[ ${run[all]-} ]] && echo "workflow changed: full pipeline"
dirs=$(sed -n 's|^\([^/]*\)/.*|\1|p' changed.txt | sort -u)
echo "top dirs: ${dirs//$'\n'/ }"
only_docs() {
    local p
    while read -r p; do
        [[ $p == @(*.md|docs/*) ]] || return 1
    done < "$1"
}
only_docs changed.txt && echo skip-ci || echo run-ci
grep -E '\.md$' changed.txt > md.txt
only_docs md.txt && echo skip-ci || echo run-ci
for ext in go md sh yml rs; do
    printf '%s=%d ' "$ext" "$(grep -c "\.$ext\$" changed.txt)"
done
echo
