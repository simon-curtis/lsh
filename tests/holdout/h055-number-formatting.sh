# printf formatting and base conversion
for n in 0 5 42 255 1024; do
    printf '%5d|%-5d|%05d|%x|%#x|%o|%+d\n' $n $n $n $n $n $n $n
done
to_base() {
    local n=$1 base=$2 digits=0123456789abcdefghijklmnopqrstuvwxyz out=
    ((n == 0)) && { echo 0; return; }
    while ((n > 0)); do
        out=${digits:n%base:1}$out
        ((n /= base))
    done
    echo "$out"
}
for b in 2 8 16 36; do
    r=$(to_base 12345 $b)
    echo "base $b: $r back=$(( $b#$r ))"
done
echo $((0x1f)) $((017)) $((2#1011)) $((16#FF)) $((64#_))
human() {
    local b=$1 u=(B K M G) i=0
    while (( b >= 1024 && i < 3 )); do (( b /= 1024, i++ )); done
    echo "$b${u[i]}"
}
echo "$(human 500) $(human 2048) $(human 5242880) $(human 9999999999)"
commas() {
    local n=$1 sign=
    [[ $n == -* ]] && sign=- n=${n#-}
    while [[ $n =~ ^([0-9]+)([0-9]{3})(.*)$ ]]; do
        n=${BASH_REMATCH[1]},${BASH_REMATCH[2]}${BASH_REMATCH[3]}
    done
    echo "$sign$n"
}
commas 1234567890; commas -1000; commas 999
printf '%s-%s;' a b c d e; echo
printf '[%6.2s][%-6s][%*d][%.3d]\n' abcdef hi 4 7 5
printf '%d\n' '"A' 010 0x10 -0
printf -v joined '%s,' 1 2 3
echo "${joined%,}"
