# set -e aborts mid-build and the EXIT trap still cleans up
set -euo pipefail
stage=init
tmp=$PWD/tmp.build
mkdir "$tmp"
finish() {
    rc=$?
    echo "stage=$stage rc=$rc"
    if [[ -d $tmp ]]; then
        echo "removing $(find "$tmp" -type f | wc -l | tr -d ' ') files"
        rm -rf "$tmp"
    fi
    [[ -d $tmp ]] || echo gone
    exit $((rc == 0 ? 0 : 40 + rc))
}
on_err() { echo "error in ${FUNCNAME[1]:-main} during $stage"; }
set -E
trap finish EXIT
trap on_err ERR

compile() {
    local unit
    for unit in "$@"; do
        echo "$unit" > "$tmp/$unit.o"
        echo "compiled $unit"
    done
}
link_all() {
    stage=link
    cat "$tmp"/*.o > "$tmp/out"
    grep -q symbol_main "$tmp/out"
    echo "linked"
}

stage=compile
compile alpha beta gamma
link_all
echo "never"
