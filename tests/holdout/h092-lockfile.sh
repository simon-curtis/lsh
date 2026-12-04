# acquire a directory lock with bounded retries
lock=$PWD/app.lock
acquire() {
    local tries=0
    until mkdir "$lock" 2>/dev/null; do
        ((++tries >= 3)) && return 1
        echo "  busy, retry $tries"
        sleep 0.01
        [[ -f release-after && $tries -ge $(<release-after) ]] && rmdir "$lock"
    done
    echo "  acquired"
}
release() { rmdir "$lock" && echo "  released"; }

echo "first"
acquire
echo "second while held"
acquire || echo "  gave up ($?)"
echo "third, holder releases after 2"
echo 2 > release-after
acquire
release
[ ! -d "$lock" ] && echo unlocked

with_lock() {
    acquire || return 75
    "$@"
    local rc=$?
    release
    return $rc
}
critical() { echo "  critical section"; return 4; }
echo "wrapped"
with_lock critical
echo "rc=$?"
rm release-after
with_lock with_lock true
echo "rc=$?"
test -e "$lock"; echo "lock exists: $?"
