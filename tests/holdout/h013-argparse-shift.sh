# long-option parsing with while/case/shift
set -u
parse() {
    local env=dev dry=false retries=3
    local -a positional=() extra=()
    while [ $# -gt 0 ]; do
        case "$1" in
            --env=*) env=${1#*=} ;;
            --env|-e)
                [ $# -ge 2 ] || { echo "error: $1 needs a value"; return 64; }
                env=$2; shift ;;
            -n|--dry-run) dry=true ;;
            --retries=*) retries=${1##*=} ;;
            --no-*) echo "disabled: ${1#--no-}" ;;
            -[a-z][a-z]*)
                local cluster=${1#-} i
                for ((i=0; i<${#cluster}; i++)); do
                    echo "flag: ${cluster:i:1}"
                done ;;
            --) shift; extra=("$@"); break ;;
            -*) echo "error: unknown $1"; return 64 ;;
            *) positional+=("$1") ;;
        esac
        shift
    done
    echo "env=$env dry=$dry retries=$retries"
    echo "positional: ${positional[*]-<none>}"
    if (( ${#extra[@]} > 0 )); then
        printf 'extra: <%s>\n' "${extra[@]}"
    fi
    $dry && echo "(nothing executed)"
    return 0
}

parse deploy web --env=prod -n --retries=5
echo "rc=$?"
parse -e "stage two" -xyz --no-cache -- --env=ignored "a b" ''
echo "rc=$?"
parse --env
echo "rc=$?"
parse --bogus
echo "rc=$?"
parse
exit $?
