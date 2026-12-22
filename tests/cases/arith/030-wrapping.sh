# every arithmetic operation wraps at 64 bits, in variables and constants too
x=9223372036854775807
((x++)); echo "$x"; ((x--)); echo "$x"; ((++x)); echo "$x"
((x -= 1)); echo "$x"; ((x *= 3)); echo "$x"
y=-9223372036854775808; echo $((y)) $((-y)) $((y / -1)) $((y % -1)) $((y - 1))
echo $((3 ** 50)) $((2 ** 63)) $((2 ** 64)) $((7 ** 0))
echo $((0xffffffffffffffff)) $((0x8000000000000000))
echo $((1 << 63)) $((1 << 64)) $((-1 >> 63)) $((-1 << 63))
declare -i total=9223372036854775807; total+=1; echo "$total"
z=999999999999999999; echo $((z + 1)); z=1000000000000000000; echo $((z * 10))
echo $((3 ** 9999999999)) $((-3 ** 3)) $((2 ** 9223372036854775807))
