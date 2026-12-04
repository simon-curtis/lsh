# read with delimiters, counts, arrays and leftover fields
printf 'one\0two words\0three\n' | while IFS= read -r -d '' item; do
    echo "item <$item>"
done
read -r -d ';' a <<< 'first part;second'
echo "a=$a"
read -r -n 4 b <<< 'abcdefgh'
echo "b=$b"
read -r -N 6 c <<< $'ab\ncdefg'
echo "c=${c//$'\n'/|}"
read -ra words <<< '  alpha   beta gamma  '
echo "${#words[@]}:${words[*]}"
IFS=, read -r x y z <<< '1,2,3,4,5'
echo "$x|$y|$z"
IFS=, read -r x y z <<< '1'
echo "$x|$y|$z"
IFS=' ,' read -r x y z <<< ' 1 , 2 ,, 3 '
echo "$x|$y|$z"
IFS=/ read -ra seg <<< '/a/b//c/'
echo "${#seg[@]}"
printf '<%s>' "${seg[@]}"; echo
read <<< '  spaced reply  '
echo "[$REPLY]"
printf 'partial' | { read -r p; echo "status=$? p=$p"; }
printf '' | { read -r p; echo "status=$? p=$p"; }
read -r -p 'prompt not shown without tty: ' q <<< 'answer'
echo "q=$q"
{
    IFS= read -r header
    count=0
    while IFS=: read -r user _ uid _; do
        (( uid >= 1000 )) && { echo "$user($uid)"; ((count++)); }
    done
    echo "$header: $count"
} <<'EOF'
accounts
root:x:0:0
dev:x:1000:1000
svc:x:999:999
qa:x:1001:1001
EOF
