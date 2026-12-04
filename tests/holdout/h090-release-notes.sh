# build release notes by grouping commit subjects by type
cat > commits <<'EOF'
a1f feat(ui): dark mode
b2e fix(core): null deref
c3d chore: bump deps
d4c feat: export csv
e5b fix(ui): button align
f6a docs: readme
0a9 feat(core)!: new config format
1b8 random commit message
EOF
declare -A sections
breaking=()
re='^([a-z]+)(\(([^)]*)\))?(!?): (.*)$'
while read -r sha subject; do
    if [[ $subject =~ $re ]]; then
        type=${BASH_REMATCH[1]}
        scope=${BASH_REMATCH[3]}
        entry="- ${scope:+**$scope**: }${BASH_REMATCH[5]} ($sha)"
        [[ ${BASH_REMATCH[4]} ]] && breaking+=("$entry")
    else
        type=other entry="- $subject ($sha)"
    fi
    sections[$type]+=$entry$'\n'
done < commits

titles=(feat:Features fix:Fixes other:Other)
{
    if (( ${#breaking[@]} > 0 )); then
        echo "### BREAKING"
        printf '%s\n' "${breaking[@]}"
    fi
    for t in "${titles[@]}"; do
        key=${t%:*}
        [[ ${sections[$key]-} ]] || continue
        echo "### ${t#*:}"
        printf '%s' "${sections[$key]}"
    done
} | tee NOTES.md
echo "lines: $(wc -l < NOTES.md | tr -d ' ')"
echo "types: $(echo ${!sections[@]} | tr ' ' '\n' | sort | tr '\n' ' ')"
