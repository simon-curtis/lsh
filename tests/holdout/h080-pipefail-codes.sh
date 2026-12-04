# exit codes through pipelines with and without pipefail
fail_with() { cat >/dev/null; return "$1"; }
src() { echo data; return "${1:-0}"; }

src 3 | fail_with 0; echo "no pipefail: $? / ${PIPESTATUS[*]}"
src 3 | fail_with 0
p=("${PIPESTATUS[@]}")
echo "statuses ${p[0]} ${p[1]}"
set -o pipefail
src 3 | fail_with 0; echo "pipefail: $?"
src 3 | fail_with 5 | fail_with 0; echo "rightmost: $?"
src 0 | fail_with 0; echo "clean: $?"
! src 3 | cat >/dev/null; echo "negated: $?"
if src 4 | grep -q nothing; then echo yes; else echo "else: $?"; fi
out=$(src 6 | tr a-z A-Z); echo "cmdsub: $? $out"
set +o pipefail
out=$(src 6 | tr a-z A-Z); echo "cmdsub off: $? $out"
exit 2 | true; echo "exit in pipe: $? still here"
true | exit 7; echo "last element: $?"

check() {
    set -o pipefail
    printf 'a\nb\n' | grep -c z | cat
}
check; echo "check: $?"
set -eo pipefail
n=$(printf 'a\nb\n' | grep -c z || true)
echo "n=$n"
printf 'x\n' | grep x | wc -l | tr -d ' '
printf 'x\n' | grep y | wc -l | tr -d ' '
echo "unreachable"
