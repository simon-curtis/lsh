# non-interactive installer driven by an answers file
cat > answers <<'EOF'
2
/opt/my app
y
core,docs, extras
EOF

declare -A summary
{
    read -r choice
    read -r target
    read -r confirm
    IFS=', ' read -r -a components
} < answers

options=(minimal standard full)
if (( choice < 1 || choice > ${#options[@]} )); then
    echo "invalid choice"; exit 1
fi
summary[profile]=${options[choice-1]}
summary[target]=$target
case ${confirm,,} in
    y|yes) summary[confirmed]=true ;;
    *) summary[confirmed]=false ;;
esac
summary[components]=${#components[@]}

for key in $(printf '%s\n' "${!summary[@]}" | sort); do
    printf '%s: %s\n' "$key" "${summary[$key]}"
done
n=0
for c in "${components[@]}"; do
    printf '  [%02d] %s\n' $((++n)) "$c"
done
read -r first < answers && echo "first answer: $first"
if read -r x < /dev/null; then echo "read something"; else echo "eof status $?"; fi
printf 'install %q\n' "$target"
