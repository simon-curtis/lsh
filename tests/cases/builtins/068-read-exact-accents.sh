for LC_ALL in C.UTF-8 C; do
    for IFS in é ' '; do
        printf 'é à é' | { read -N4 one two; printf '%s [%s][%s]\n' "$?" "$one" "$two" | od -An -c; }
        printf 'é à é' | { read -N4 -a list; printf '%s [%s]\n' "${#list[@]}" "${list[@]}" | od -An -c; }
        printf '\\é\\à\\\\é' | { read -N3 one; printf '%s [%s]\n' "$?" "$one" | od -An -c; }
        printf '\\é\\à\\\\é' | { read -n3 one; printf '%s [%s]\n' "$?" "$one" | od -An -c; }
    done
done
LC_ALL=C.UTF-8
IFS=' '
printf 'a\303' | { read -N2 one; printf '%s [%s]\n' "$?" "$one" | od -An -c; }
printf '\303 b c' | { read -N2 one; printf '%s [%s]\n' "$?" "$one" | od -An -c; }
