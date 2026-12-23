trap 'echo "return in ${FUNCNAME:-main}"' RETURN
plain() { echo plain; }
plain
marks() { trap 'echo own; false' RETURN; plain; return 5; }
marks
echo "status $?"
plain
trap 'echo "return $?"' RETURN
declare -ft plain
declare -F
plain
declare +ft plain
printf 'echo sourced\nreturn 3\n' > part
. ./part
echo "status $?"
set -T
echo "$-" | tr -cd T
echo
shopt -o functrace
plain
(plain)
echo "$(plain)"
set +T
trap - RETURN

trap 'echo "error at $LINENO"' ERR
fails() {
    false
    echo in
}
fails
broken() { false; }
broken
if broken; then :; fi
(false; echo sub)
shows() { trap -p ERR; trap 'echo inner' ERR; false; }
shows
set -E
broken
(false; echo sub)
shopt -s extdebug
shopt -o errtrace functrace
trap 'echo last; false' EXIT
