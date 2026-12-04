# detect and normalise CRLF line endings the way a Windows hook would
printf 'alpha\r\nbeta\r\ngamma\r\n' > dos.txt
printf 'alpha\nbeta\n' > unix.txt
printf 'mixed\r\nplain\nlast\r' > mixed.txt

count_crlf() {
    local n=0 line
    while IFS= read -r line || [[ -n $line ]]; do
        [[ $line == *$'\r' ]] && ((n++))
    done < "$1"
    echo "$n"
}

for f in dos.txt mixed.txt unix.txt; do
    c=$(count_crlf "$f")
    total=$(grep -c '' "$f")
    if [ "$c" -eq 0 ]; then
        style=lf
    elif [ "$c" -eq "$total" ]; then
        style=crlf
    else
        style=mixed
    fi
    echo "$f: $c/$total $style"
    if [ $style != lf ]; then
        tr -d '\r' < "$f" > "$f.tmp" && mv "$f.tmp" "$f"
        echo "  converted, now $(count_crlf "$f") crlf, $(wc -c < "$f") bytes"
    fi
done

line=$'value\r'
echo "len before=${#line} after=${line%$'\r'}:${#line}"
clean=${line%$'\r'}
echo "clean len=${#clean}"
cat dos.txt | paste -s -d, -
