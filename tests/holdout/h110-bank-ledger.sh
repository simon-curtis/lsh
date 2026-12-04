# apply transactions and enforce balance rules
declare -A balance
history=()
apply() {
    local op=$1 who=$2 amt=${3:-0} to=${4:-}
    [[ $amt =~ ^[0-9]+$ ]] || return 3
    case $op in
        open)
            [[ -v balance[$who] ]] && return 4
            balance[$who]=$amt ;;
        dep) [[ -v balance[$who] ]] || return 5
            (( balance[$who] += amt )) || true ;;
        wd) [[ -v balance[$who] ]] || return 5
            (( balance[$who] >= amt )) || return 6
            (( balance[$who] -= amt )) || true ;;
        xfer)
            [[ -v balance[$to] ]] || return 5
            apply wd "$who" "$amt" || return
            apply dep "$to" "$amt" ;;
        *) return 2 ;;
    esac
}
reasons=([2]=badop [3]=badamount [4]=exists [5]=noaccount [6]=funds)
line=0
while read -r -a t; do
    ((++line))
    if apply "${t[@]}"; then
        history+=("${t[0]}")
    else
        rc=$?
        echo "line $line (${t[*]}): ${reasons[rc]}"
    fi
done <<'EOF'
open ann 100
open bo 50
open ann 5
dep ann 25
wd bo 80
xfer ann 60 bo
xfer bo 1 zed
xfer bo 500 ann
wd ann -5
burn ann 1
dep carl 1
wd bo 110
EOF
for who in ann bo; do echo "$who: ${balance[$who]}"; done
echo "applied: ${history[*]}"
printf '%s\n' "${history[@]}" | sort | uniq -c | sed 's/^ *//'
