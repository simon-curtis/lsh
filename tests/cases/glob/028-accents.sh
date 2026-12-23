LC_ALL=C.UTF-8
shopt -s extglob
check() {
    "$@" && echo "yes: $*" || echo "no: $*"
}
is() { [[ $1 == $2 ]]; }
check is é '?'
check is é '[[:alpha:]]'
check is é '[[:upper:]]'
check is é '[é]'
check is é '[!a]'
check is é '[!é]'
check is é '[à-ü]'
check is é '[[=é=]]'
check is - '[é-]'
check is éà '+([[:alpha:]])'
check is éé '*(é)'
check is éa '!(é)'
check is 日本 '??'
check is $'\xe9' '?'
check is é $'\xc3*'
case É in [[:lower:]]) echo lower ;; [[:upper:]]) echo upper ;; esac
[[ à =~ ^.$ ]] && echo regex
shopt -s nocasematch
check is ÉA éa
check is É '[à-ü]'
check is É '[[:lower:]]'
check is A '[[:lower:]]'
shopt -u nocasematch
LC_ALL=C
check is é '?'
check is é '??'
check is é '[[:alpha:]]*'
[[ é =~ ^.$ ]] || echo two bytes
LC_ALL= LC_CTYPE=C.UTF-8 LANG=C
check is é '?'

LC_ALL=C.UTF-8
dir=$(mktemp -d)
cd "$dir"
touch é Ü àb a ab
echo ?
echo [[:lower:]]
echo [é]* [!a-z]*
echo *[!a]
shopt -s nocaseglob
echo [éü]
cd /
rm -r "$dir"
