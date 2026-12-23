file=$(mktemp)
printf 'one\ntwo\nthree\nfour' > "$file"
{ read -r first; echo "read $first"; cat; echo; } < "$file"
{ read -r -n 2 part; read -r rest; echo "$part|$rest"; head -n 1; read -r last; echo "$last $?"; } < "$file"
while read -r line; do (read -r other; echo "$line, $other"); done < "$file"
{ mapfile -t -n 1 lines; read -r next; echo "${lines[*]}, $next"; } < "$file"
{ mapfile -t -s 1 -n 2 lines; read -r next; echo "${lines[*]}, $next"; } < "$file"
exec 5<> "$file"
read -r -u 5 first
echo TWO >&5
exec 5>&-
cat "$file"
echo
{ read -r first; cat; } << END
$(printf 'line %d\n' {1..400})
END
printf '%s\n' a b c | { read -r first; cat; }
printf '%0600d\nend\n' 7 > "$file"
{ read -r long; read -r end; echo "${#long} $end"; } < "$file"
rm -f "$file"
