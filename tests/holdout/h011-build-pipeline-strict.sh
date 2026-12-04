# CI build with strict mode, stage functions and a cleanup trap
set -euo pipefail
workdir=$PWD/build.tmp
cleanup() {
    local status=$?
    rm -rf "$workdir"
    if [ -d "$workdir" ]; then echo "leak"; else echo "cleaned (status $status)"; fi
}
trap cleanup EXIT

log() { printf '==> %s\n' "$*"; }

stage_prepare() {
    mkdir -p "$workdir/src" "$workdir/dist"
    for m in core cli util; do
        printf 'module %s\n' "$m" > "$workdir/src/$m.mod"
    done
}
stage_build() {
    local src
    for src in "$workdir"/src/*.mod; do
        local name
        name=$(basename "$src" .mod)
        tr 'a-z' 'A-Z' < "$src" > "$workdir/dist/$name.o"
        log "built $name"
    done
}
stage_package() {
    cat "$workdir"/dist/*.o | tee "$workdir/pkg" | wc -l | tr -d ' '
}
stage_verify() {
    grep -q 'MODULE CLI' "$workdir/pkg"
    grep -q 'MODULE GUI' "$workdir/pkg"
    log "verify passed"
}

for stage in prepare build package verify; do
    log "stage: $stage"
    "stage_$stage"
done
log "unreachable"
