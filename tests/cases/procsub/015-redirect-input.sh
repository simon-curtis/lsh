exec 3< <(echo a; echo b)
read -r first <&3
read -r second <&3
echo "$first $second"
exec 3<&-
head -n 1 < <(yes)
while read -r line; do
    echo "got $line"
    [ "$line" = 2 ] && break
done < <(for ((i = 0; ; i++)); do echo "$i" || break; done 2>/dev/null)
echo out
