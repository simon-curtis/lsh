# field widths and precisions: bytes, except for the wide conversions in a UTF-8 locale
show() {
    printf '%s: ' "$1"
    printf "$@" 2>&1 | sed 's/^.*line [0-9]*: //' | tr ' \0' '.@'
    echo
}
sweep() {
    local spec value
    for spec in 6 -6 06 .2 6.3 -6.3 .0; do
        for value in éà 'aé€😀z' $'é\ta' 'a b' ''; do
            show "[%$spec$1]" "$value"
        done
    done
    show "[%*$1][%*$1]" 7 é -7 é
    show "[%*.*$1][%*.*$1]" 7 2 éà 7 -2 éà
}
for LC_ALL in C.UTF-8 C; do
    echo "== $LC_ALL"
    for conversion in s b c ls lc hs Ls lls; do
        sweep "$conversion"
    done
    for value in $'a\xffé' $'\xc3'; do
        for conversion in s b c ls lc; do
            show "[%6$conversion][%-6.1$conversion][%.2$conversion]" "$value" "$value" "$value"
        done
    done
    show '[%8(é%Y)T][%-8(é%Y)T][%.3(é%Y)T]' 86400 86400 86400
    show '[%06d][%-6x][%6.3u][%+08.2f]' "'a" 255 7 1.5
    show '[%6b]z' 'é\n'
    show '[%6b]z' 'é\cq'
    printf -v field '[%5s][%-5ls][%5c]' é é a
    printf '%s\n' "${field// /.}"
done
LC_ALL=C.UTF-8
for conversion in q Q S C lq lQ lS hC; do
    for spec in 6 -6 06 6.4 .0; do
        for value in éà 'a b' ''; do
            show "[%$spec$conversion]" "$value"
        done
    done
done
show '[%.2Q][%.2q]' 'a b' 'a b'
for locale in C C.UTF-8; do
    LC_ALL=$locale "$BASH" -c 'printf "[%4s][%4ls]\n" é é' | tr ' ' .
    LC_ALL= LC_CTYPE=$locale "$BASH" -c 'printf "[%4s][%4ls]\n" é é' | tr ' ' .
done
