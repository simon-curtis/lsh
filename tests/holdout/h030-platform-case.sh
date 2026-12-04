# choose install settings per platform with case patterns
detect() {
    local sys=$1 machine=$2 os arch
    case $sys in
        MINGW*|MSYS*|CYGWIN*) os=windows ;;
        Linux) os=linux ;;
        Darwin) os=darwin ;;
        *) echo "unsupported system: $sys"; return 1 ;;
    esac
    case $machine in
        x86_64|amd64) arch=x64 ;;
        aarch64|arm64) arch=arm64 ;;
        i[3-6]86) arch=x86 ;;
        armv[67]*) arch=arm ;;
        *) echo "unsupported arch: $machine"; return 2 ;;
    esac
    local ext=tar.gz exe=
    [[ $os == windows ]] && { ext=zip; exe=.exe; }
    echo "tool-$os-$arch.$ext (binary: tool$exe)"
}

while read -r sys machine; do
    detect "$sys" "$machine" || echo "  -> code $?"
done <<'EOF'
MINGW64_NT-10.0 x86_64
MSYS_NT-10.0 i686
Linux aarch64
Linux armv7l
Darwin arm64
SunOS sparc
Linux mips
EOF

for v in a1 b2 'c?' '*' '[x]'; do
    case $v in
        '*') echo "$v literal star" ;;
        [[:alpha:]][[:digit:]]) echo "$v alnum pair" ;;
        ?\?) echo "$v ends with qmark" ;;
        \[*\]) echo "$v bracketed" ;;
        *) echo "$v other" ;;
    esac
done
case abc in
    a*) echo one ;&
    zzz) echo two ;;&
    *c) echo three ;;
esac
