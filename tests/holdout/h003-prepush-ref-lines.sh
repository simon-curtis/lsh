# pre-push hook: read ref lines from a heredoc and block protected branches
zero=0000000000000000000000000000000000000000
protected=(main release/*)
is_protected() {
    local branch=$1 pat
    for pat in "${protected[@]}"; do
        # shellcheck disable=SC2053
        [[ $branch == $pat ]] && return 0
    done
    return 1
}

blocked=()
total=0
while read -r local_ref local_sha remote_ref remote_sha; do
    ((total++))
    branch=${remote_ref#refs/heads/}
    if [[ $remote_ref == refs/tags/* ]]; then
        echo "tag ${remote_ref##*/}"
        continue
    fi
    if [ "$local_sha" = "$zero" ]; then
        action=delete
    elif [ "$remote_sha" = "$zero" ]; then
        action=create
    else
        action=update
    fi
    printf '%-7s %s (%s..%s)\n' "$action" "$branch" "${remote_sha:0:7}" "${local_sha:0:7}"
    if is_protected "$branch" && [[ $action != create ]]; then
        blocked+=("$branch")
    fi
done <<EOF
refs/heads/topic 1111111aaaa refs/heads/topic $zero
refs/heads/main 2222222bbbb refs/heads/main 3333333cccc
(delete) $zero refs/heads/release/1.2 4444444dddd
refs/tags/v1.0 5555555eeee refs/tags/v1.0 $zero
refs/heads/feature/x 6666666ffff refs/heads/feature/x 7777777abcd
EOF

echo "total: $total"
echo "blocked: ${#blocked[@]} -> ${blocked[*]}"
exit ${#blocked[@]}
