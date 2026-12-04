# verify a download against a checksum list before installing
mkdir -p dl inst
printf 'alpha contents\n' > dl/alpha.pkg
printf 'beta\n' > dl/beta.pkg
printf 'tampered!!\n' > dl/gamma.pkg

checksum() {
    local data sum=0 i c
    data=$(cat "$1")
    for ((i = 0; i < ${#data}; i++)); do
        printf -v c '%d' "'${data:i:1}"
        sum=$(( (sum * 31 + c) % 65521 ))
    done
    printf '%04x' "$sum"
}

{
    echo "$(checksum dl/alpha.pkg)  alpha.pkg"
    echo "$(checksum dl/beta.pkg)  beta.pkg"
    echo "0000  gamma.pkg"
    echo "ffff  delta.pkg"
} > SUMS
cat SUMS

status=0
while read -r want name; do
    src=dl/$name
    if [ ! -r "$src" ]; then
        echo "$name: missing"
        status=$((status | 2))
        continue
    fi
    got=$(checksum "$src")
    if [[ $got = "$want" ]]; then
        cp "$src" inst/ && echo "$name: ok"
    else
        echo "$name: mismatch"
        status=$((status | 4))
    fi
done < SUMS
ls inst | paste -sd' ' -
exit $status
