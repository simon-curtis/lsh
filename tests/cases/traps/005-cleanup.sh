# the temp file cleanup idiom
cleanup() { rm -f work.tmp; echo cleaned; [ -e work.tmp ] || echo removed; }
trap cleanup EXIT
echo data > work.tmp
set -e
false
echo not-reached
