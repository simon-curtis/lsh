# convert between Windows and unix style paths
to_unix() {
    local p=${1//\\//}
    if [[ $p =~ ^([A-Za-z]):(/.*)?$ ]]; then
        local drive=${BASH_REMATCH[1]}
        p=/${drive,,}${BASH_REMATCH[2]}
    fi
    printf '%s\n' "$p"
}
to_win() {
    local p=$1
    case $p in
        /[a-z]|/[a-z]/*)
            local d=${p:1:1}
            p=${d^^}:${p:2}
            [[ ${#p} == 2 ]] && p+=/ ;;
    esac
    printf '%s\n' "${p//\//\\}"
}

while IFS= read -r w; do
    u=$(to_unix "$w")
    back=$(to_win "$u")
    printf '%s => %s => %s\n' "$w" "$u" "$back"
done <<'EOF'
C:\Users\dev\file.txt
D:\Program Files\App\
e:
relative\path\here
\\server\share\f
C:/already/forward
EOF

x='a\tb\nc'
echo "$x"
printf '%s\n' "$x"
printf '%b\n' "$x"
echo -e "$x"
echo ${#x}
