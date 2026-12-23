# each bad option is named, with the usage where bash prints it
name=${BASH##*/}
name=${name%.exe}
check() {
    echo "== $*"
    "$BASH" "$@" 2>&1 < /dev/null | sed "s|$BASH|SHELL|g; s|$name:|SHELL:|g; s|$name \[|SHELL [|; 3q"
    echo "status ${PIPESTATUS[0]}"
}
show='echo "ran $-"'
check --bogus
check --bogus -c "$show"
check ---
check --norc=1
check --norc --bogus
check --version --bogus
check -x --norc -c "$show"
check -c --version
check --rcfile
check --init-file
check --norc --rcfile
check -Z
check +Z
check -Z -c "$show"
check -xZ -c "$show"
check -c -Z "$show"
check +login -c "$show"
check -o nope -c "$show"
check +o nope
check -o ''
check -o e -c "$show"
check -o -c "$show"
check -ox nope
check -O nope -c "$show"
check +O nope
check -O ''
check -O nope -Z
check -O nope missing
check -c
check -c -c
check -c --
check -e -Z
check -ec
check -eo nope
check -eO nope
