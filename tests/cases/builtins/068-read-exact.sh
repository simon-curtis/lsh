show() { printf '%s:' "$?"; printf ' [%q]' "$@"; echo; }
printf '\nab' | { read -rN1 first; read -N1 second; show "$first" "$second"; }
printf '  a ' | { read -rN4 one; show "$one"; }
printf ' a b c' | { two=old; read -N5 one two; show "$one" "$two"; }
printf ' a b c' | { read -N5; show "$REPLY"; }
printf ' a b c' | { read -N5 -a list; show "${#list[@]}" "${list[@]}"; }
printf ' a b c' | { list=(old); read -N0 -a list; show "${#list[@]}"; }
printf ' a b c' | { one=old; read -N0 one; show "$one"; }
printf ' a ' | { read -N9 one two; show "$one" "$two"; }
printf '' | { one=old; read -N9 one; show "$one"; }
printf ' a\\ \\\nb\\\\ c' | { read -N6 one; show "$one"; }
printf ' a\\ \\\nb\\\\ c' | { read -rN6 one; show "$one"; }
printf 'a:b c:' | { read -d: -N6 one two; show "$one" "$two"; }
printf ' a b c' | { read -t 5 -n1 -N3 one two; show "$one" "$two"; }
for IFS in : ' :' ''; do
    printf ':a::b:' | { read -N6 one two; show "$one" "$two"; }
    printf ':a::b:' | { read -N6 -a list; show "${list[@]}"; }
    printf ':a::b:' | { read -n6 one two; show "$one" "$two"; }
done
unset IFS
printf '  a b  \n' | { read; show "$REPLY"; }
printf '  a b  \n' | { read -n6; show "$REPLY"; }
printf '  a b  \n' | { read -n6 one; show "$one"; }
