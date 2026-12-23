line=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa!
echo $line | grep -P '^(a+)+$' 2>&1; echo "status ${PIPESTATUS[1]}"
echo $line | grep -cP '^(a+)+$' 2>&1; echo "status ${PIPESTATUS[1]}"
echo $line | grep -qP '^(a|aa)+$' 2>&1; echo "status ${PIPESTATUS[1]}"
printf 'ok a\n%s\nok b\n' $line | grep -P 'ok|^(a+)+$' 2>&1; echo "status ${PIPESTATUS[1]}"
long=$(printf '%0100000d' 0)
for pattern in '^(0|1)*$' '^(?:00|1)+$' '^(0*?)x|0$' '(?:0(?=0))+0$' '^0*+$' '^(?>0|1)*$'; do
    echo "$long" | grep -cP "$pattern"
    echo "status ${PIPESTATUS[1]}"
done
