show() { printf '[%q]' "$@"; echo; }
for blank in $'\r' $'\v' $'\f'; do
    text="${blank}x${blank}${blank}y ${blank}z:$blank:w$blank"
    IFS=$blank
    show $text
    IFS="$blank "
    show $text
    IFS="$blank:"
    show $text
done
IFS=$'\r\n'
show $(printf 'one\r\ntwo words\r\n')
