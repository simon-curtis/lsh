# forward "$@" through layers and compare with $* forms
inspect() {
    local i=0 a
    echo "argc=$#"
    for a in "$@"; do
        i=$((i+1))
        printf '  %d=<%s>\n' "$i" "$a"
    done
}
layer1() { inspect "$@"; }
layer2() { layer1 "$@"; }
layer3() { layer2 "$@"; }
star()   { inspect "$*"; }
naked()  { inspect $@; }

args=('a b' '' '*' "it's" $'tab\there' '"q"' 'back\slash')
layer3 "${args[@]}"
echo "--- star"
star "${args[@]:0:3}"
echo "--- naked"
set -f
naked "${args[@]:0:4}"
set +f
echo "--- shifted"
drop_two() { shift 2; layer3 "$@"; }
drop_two one two 'three four' five
drop_two one || echo "shift failed $?"
echo "--- prefixed"
wrap() { inspect pre"$@"post; }
wrap x 'y z' w
wrap
echo "--- reorder"
rotate() {
    set -- "${@:2}" "$1"
    inspect "$@"
    echo "last=${@: -1} second=${2} all=$*"
}
rotate first 'second item' third
echo "--- requote"
printf '%q ' 'a b' "it's" '' plain; echo
saved=$(printf '%q ' "${args[@]}")
eval "set -- $saved"
echo "restored $# <$1> <$4> <$7>"
