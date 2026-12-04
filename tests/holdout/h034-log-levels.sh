# count log levels and extract error messages
cat > app.log <<'EOF'
[INFO] start module=core
[WARN] disk low module=store pct=91
[ERROR] write failed module=store code=28
[INFO] retry module=store
[ERROR] timeout module=net code=110
[DEBUG] ignored line
garbage without level
[ERROR] write failed module=store code=28
[info] lower case module=core
EOF

declare -A level module_errors
unparsed=0
re='^\[([A-Z]+)\] (.*)$'
while IFS= read -r line; do
    if [[ $line =~ $re ]]; then
        lv=${BASH_REMATCH[1]} rest=${BASH_REMATCH[2]}
        level[$lv]=$((level[$lv] + 1))
        if [ "$lv" = ERROR ]; then
            mod=${rest#*module=}
            mod=${mod%% *}
            ((module_errors[$mod]++))
        fi
    else
        ((unparsed++))
    fi
done < app.log

for k in $(echo "${!level[@]}" | tr ' ' '\n' | sort); do
    bar=$(printf '%*s' "${level[$k]}" '' | tr ' ' '#')
    printf '%-6s %2d %s\n' "$k" "${level[$k]}" "$bar"
done
echo "unparsed=$unparsed"
for m in $(echo "${!module_errors[@]}" | tr ' ' '\n' | sort); do
    echo "errors in $m: ${module_errors[$m]}"
done
grep -i '^\[info\]' app.log | wc -l | tr -d ' '
sed -n 's/^\[ERROR\] \(.*\) module=.* code=\([0-9]*\)$/\2: \1/p' app.log | sort -n | uniq
