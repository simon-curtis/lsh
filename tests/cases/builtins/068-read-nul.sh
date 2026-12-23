for flags in -N3 -rN3 -n3 -r; do
    printf 'a\0b\0\0 c d\n' | { read $flags; printf '%s [%s]\n' "$?" "$REPLY" | od -An -c; }
    printf 'a\0b\0\0 c d\n' | { read $flags one two; printf '%s [%s][%s]\n' "$?" "$one" "$two" | od -An -c; }
done
printf 'a\0b\0\0 c' | { read -d '' -N4 one; printf '%s [%s]\n' "$?" "$one" | od -An -c; }
printf 'a\0b\0\0 c' | { read -d '' one; read -d '' two; printf '%s [%s][%s]\n' "$?" "$one" "$two" | od -An -c; }
