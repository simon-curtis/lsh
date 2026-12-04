# prepare-commit-msg hook: prefix the message with a ticket from the branch file
set -e
mkdir -p .git
echo 'ref: refs/heads/feature/PROJ-118-fix-thing' > .git/HEAD
cat > .git/COMMIT_EDITMSG <<'EOF'
Fix the thing

It was broken & did / not work.
# Please enter the commit message.
# Lines starting with '#' are ignored.
EOF

head_ref=$(<.git/HEAD)
branch=${head_ref#ref: refs/heads/}
ticket=$(echo "$branch" | grep -oE '[A-Z]+-[0-9]+' || true)
msg=.git/COMMIT_EDITMSG

add_prefix() {
    [ -n "$ticket" ] || return 0
    if grep -q "^\[$ticket\]" "$msg"; then
        echo "already prefixed"
        return 0
    fi
    sed -i "1s/^/[$ticket] /" "$msg"
    echo "prefixed with $ticket"
}

add_prefix
add_prefix
sed -i '/^#/d' "$msg"
echo "--- message"
cat "$msg"
echo "--- lines: $(wc -l < "$msg")"

echo 'ref: refs/heads/main' > .git/HEAD
branch=$(sed 's|^ref: refs/heads/||' .git/HEAD)
ticket=$(grep -oE '[A-Z]+-[0-9]+' <<<"$branch") || echo "no ticket (status $?)"
add_prefix
echo "branch=$branch ticket=[${ticket}]"
