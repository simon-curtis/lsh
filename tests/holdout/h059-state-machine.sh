# traffic light state machine driven by an event list
state=red
transitions=0
declare -a log
step() {
    local event=$1
    case $state:$event in
        red:timer)      state=green ;;
        green:timer)    state=yellow ;;
        yellow:timer)   state=red ;;
        green:button)   state=yellow ;;
        *:fault)        state=flashing ;;
        flashing:reset) state=red ;;
        flashing:*)     return 2 ;;
        *)              return 1 ;;
    esac
    ((transitions++))
    return 0
}

for ev in timer button button timer timer fault timer reset timer timer; do
    before=$state
    if step "$ev"; then
        log+=("$before-($ev)->$state")
    else
        case $? in
            1) log+=("$state ignores $ev") ;;
            2) log+=("locked: $ev") ;;
        esac
    fi
done

printf '%s\n' "${log[@]}"
echo "final=$state transitions=$transitions"
printf '%s\n' "${log[@]}" | grep -c -- '->'
printf '%s\n' "${log[@]}" | grep -o '>[a-z]*$' | tr -d '>' | sort | uniq -c | sed 's/^ *//'
