# process a Windows CRLF log with a read loop
printf 'id;level;msg\r\n1;ok;started\r\n2;fail;bad  thing\r\n3;ok;  padded  \r\n4;fail;last without newline' > win.log

n=0
fails=()
while IFS=';' read -r id level msg || [[ -n $id ]]; do
    msg=${msg%$'\r'}
    if (( n++ == 0 )); then
        continue
    fi
    printf '#%s %-4s <%s>\n' "$id" "$level" "$msg"
    [ "$level" = fail ] && fails+=("$id")
done < win.log
echo "rows=$((n-1)) fails=${fails[*]}"
echo "newlines: $(wc -l < win.log | tr -d ' ')"

while read -r line; do
    echo "default IFS: <${line%$'\r'}>"
done < win.log

printf '  indented \\t text  \\\n  continued\n' > raw
read -r a < raw
echo "-r: <$a>"
IFS= read -r b < raw
echo "IFS=: <$b>"
read c < raw
echo "plain: <$c>"
printf 'a:b::c:\n' | { IFS=: read -r p q r s t; echo "<$p><$q><$r><$s><$t>"; }
printf 'one two three four\n' | { read -r x y; echo "x=$x y=$y"; }
