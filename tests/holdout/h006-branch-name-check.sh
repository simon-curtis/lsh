# checkout hook: validate branch names and derive ticket ids
check_branch() {
    local name=$1
    case $name in
        main|develop) echo "$name: trunk"; return 0 ;;
        *' '*|*..*|-*|*/) echo "$name: invalid"; return 2 ;;
    esac
    local prefix=${name%%/*} rest=${name#*/}
    if [ "$prefix" = "$name" ]; then
        echo "$name: missing prefix"
        return 1
    fi
    case $prefix in
        feature|bugfix|hotfix) ;;
        *) echo "$name: unknown prefix $prefix"; return 1 ;;
    esac
    if [[ $rest =~ ^([A-Z]+)-([0-9]+)(-(.*))?$ ]]; then
        local slug=${BASH_REMATCH[4]//-/ }
        echo "$name: ${prefix^^} ticket=${BASH_REMATCH[1]}#$((10#${BASH_REMATCH[2]})) title='${slug^}'"
    else
        echo "$name: no ticket"
        return 3
    fi
}

declare -a codes
for b in main feature/ABC-0042-add-login bugfix/XY-7 "hot fix" topic/QQ-1 \
         justname feature/nothing 'feature/..' -dash release/ hotfix/Z-009-a-b-c; do
    check_branch "$b"
    codes+=($?)
done
echo "codes: ${codes[*]}"
IFS=+
echo "sum: $(( ${codes[*]} ))"
