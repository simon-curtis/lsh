# Patterns read by byte when they or the text hold a byte that is not part of a character.
texts=($'a\377b' $'\377' $'\303\251\377' $'\377\303\251' $'\303' $'\303\251')
patterns=('?' '??' '???' 'a?b' '[!a]' 'a[!z]b' $'a[\377]b' $'[!\377]' '[[:alpha:]]*' '*[![:alpha:]]' $'\303*' $'*\251' $'[\200-\377]*' '@(?|??)' '!(a)')
shopt -s extglob
show() { printf '%s' "$1" | od -An -to1 | tr -d '\n'; }
for LC_ALL in C.UTF-8 C; do
    echo "== $LC_ALL"
    for text in "${texts[@]}"; do
        for pattern in "${patterns[@]}"; do
            [[ $text == $pattern ]] && printf 1 || printf 0
            case $text in $pattern) printf 1 ;; *) printf 0 ;; esac
            printf ' '
        done
        echo
        for pattern in '?' '??' '[[:alpha:]]'; do
            show "${text#$pattern}"; printf ,; show "${text##$pattern}"; printf ,
            show "${text%$pattern}"; printf ,; show "${text%%$pattern}"; printf ' |'
        done
        echo
    done
done
