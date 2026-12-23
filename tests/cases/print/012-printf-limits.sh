# integer conversions at and past 64 bits, and arguments that are only partly numbers
for value in -1 -0x10 9223372036854775807 9223372036854775808 18446744073709551615 18446744073709551616 \
    -9223372036854775808 -9223372036854775809 0xffffffffffffffff 01777777777777777777777 \
    99999999999999999999x 08 0x 0xg 2#11 1e3 +5 '' ' 7' '7 ' "'a"; do
    printf '%d %u %x %o|%-5x|%.3u\n' "$value" "$value" "$value" "$value" "$value" "$value" 2>&1
    echo "$value: $?"
done | sed 's/^.*: line [0-9]*: //'
