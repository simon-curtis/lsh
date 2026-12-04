# check required tools and shadow commands safely
require() {
    local tool missing=()
    for tool; do
        command -v "$tool" >/dev/null 2>&1 || missing+=("$tool")
    done
    if ((${#missing[@]})); then
        echo "missing: ${missing[*]}"
        return 1
    fi
    echo "all present"
}
require cat sort grep
require cat definitely-not-a-tool another-missing
echo "rc=$?"

echo() { builtin echo "[wrapped] $*"; }
echo hello
command echo plain
builtin echo builtin
unset -f echo
echo restored

cat() { command cat "$@" | tr a-z A-Z; }
printf 'shout\n' | cat
command cat <<< quiet
unset -f cat

command -v echo
command -v if
myfn() { :; }
command -v myfn
command -v nothing-here || echo "status $?"
type -t cd source '[' '[[' while myfn
nothing-here 2>/dev/null; echo "not found: $?"
mkdir adir; ./adir 2>/dev/null; echo "directory: $?"
./missing.sh 2>/dev/null; echo "missing path: $?"
