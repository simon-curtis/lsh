# run every hook script in hooks.d in order and stop on the first hard failure
mkdir hooks.d
cat > hooks.d/10-format.sh <<'EOF'
echo "formatting $# files"
for f; do echo " - $f"; done
EOF
cat > hooks.d/20-warn.sh <<'EOF'
echo "warning only from ${HOOK_NAME}"
exit 77
EOF
cat > hooks.d/30-fail.sh <<'EOF'
echo "checking: $*"
[ $# -lt 3 ]
EOF
cat > hooks.d/40-never.sh <<'EOF'
echo "should not run"
EOF

run_hooks() {
    local hook status warned=0
    for hook in hooks.d/*.sh; do
        local name=${hook##*/}
        name=${name%.sh}
        HOOK_NAME=${name#*-} "$BASH" "$hook" "$@"
        status=$?
        case $status in
            0) echo "[$name] passed" ;;
            77) echo "[$name] warned"; warned=$((warned+1)) ;;
            *) echo "[$name] failed with $status"; return $status ;;
        esac
    done
    echo "warnings=$warned"
}

run_hooks "a b.txt" 'c*.txt'
echo "first run: $?"
echo "HOOK_NAME after: ${HOOK_NAME-unset}"
run_hooks one two three
rc=$?
echo "second run: $rc"
exit $((rc * 3))
