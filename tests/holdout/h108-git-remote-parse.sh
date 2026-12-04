# derive owner and repo from different git remote forms
parse_remote() {
    local url=$1 host path
    url=${url%/}
    url=${url%.git}
    case $url in
        git@*:*)
            host=${url#git@}; host=${host%%:*}
            path=${url#*:} ;;
        ssh://*|https://*|http://*)
            url=${url#*://}
            url=${url#*@}
            host=${url%%/*}
            host=${host%:*}
            path=${url#*/} ;;
        /*|./*|../*)
            echo "local $(basename "$url")"
            return 0 ;;
        *)
            echo "unrecognised"
            return 1 ;;
    esac
    local repo=${path##*/} owner=${path%/*}
    [[ $owner == "$path" ]] && owner=-
    echo "host=$host owner=$owner repo=$repo"
}
cat > remotes <<'EOF'
origin git@git.test:acme/widgets.git
upstream https://git.test/acme/widgets
mirror ssh://git@mirror.test:2222/group/sub/widgets.git/
token https://x-token:abc@git.test/acme/tools.git
backup ../backups/widgets.git
weird widgets
bare git@git.test:solo.git
EOF
bad=0
while read -r name url; do
    printf '%-9s' "$name"
    parse_remote "$url" || ((bad++))
done < remotes
echo "bad=$bad"
exit $bad
