# render an aligned table with printf and computed widths
rows=('name|qty|unit price' 'screw|1200|0.05' 'long bracket name|3|12.50' 'nut|0|0.02')
widths=()
for row in "${rows[@]}"; do
    IFS='|' read -ra cols <<< "$row"
    for i in "${!cols[@]}"; do
        (( ${#cols[i]} > ${widths[i]:-0} )) && widths[i]=${#cols[i]}
    done
done
rule() {
    local w out=+
    for w in "${widths[@]}"; do
        local dashes
        printf -v dashes '%*s' $((w + 2)) ''
        out+=${dashes// /-}+
    done
    echo "$out"
}
emit() {
    local IFS='|' i
    local -a cols
    read -ra cols <<< "$1"
    printf '|'
    for i in "${!cols[@]}"; do
        if [[ ${cols[i]} =~ ^[0-9.]+$ ]]; then
            printf ' %*s |' "${widths[i]}" "${cols[i]}"
        else
            printf ' %-*s |' "${widths[i]}" "${cols[i]}"
        fi
    done
    echo
}
rule
emit "${rows[0]}"
rule
for row in "${rows[@]:1}"; do emit "$row"; done
rule
echo "widths: ${widths[*]}"
