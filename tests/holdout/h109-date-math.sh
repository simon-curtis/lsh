# calendar arithmetic without the date command
is_leap() { (( ($1 % 4 == 0 && $1 % 100 != 0) || $1 % 400 == 0 )); }
days_in() {
    local y=$1 m=$((10#$2))
    case $m in
        4|6|9|11) echo 30 ;;
        2) if is_leap "$y"; then echo 29; else echo 28; fi ;;
        *) echo 31 ;;
    esac
}
day_of_year() {
    local y m d i total=0
    IFS=- read -r y m d <<< "$1"
    for ((i=1; i<10#$m; i++)); do
        (( total += $(days_in "$y" $i) ))
    done
    echo $(( total + 10#$d ))
}
weekday() {
    local y m d names=(Sun Mon Tue Wed Thu Fri Sat)
    IFS=- read -r y m d <<< "$1"
    local t=(0 3 2 5 0 3 5 1 4 6 2 4)
    (( m = 10#$m, d = 10#$d ))
    (( m < 3 )) && (( y-- ))
    echo "${names[(y + y/4 - y/100 + y/400 + t[m-1] + d) % 7]}"
}
for date in 2024-01-01 2024-02-29 2024-03-01 2023-12-31 2000-09-08 1999-08-09; do
    printf '%s doy=%03d %s\n' "$date" "$(day_of_year $date)" "$(weekday $date)"
done
for y in 1900 2000 2023 2024; do
    is_leap $y && echo "$y leap" || echo "$y common"
done
printf '%(%Y-%m-%d %H:%M:%S)T\n' 0
printf '%(%d/%m/%y)T\n' 86400
