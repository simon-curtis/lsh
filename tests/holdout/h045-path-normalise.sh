# normalise relative paths with . and .. segments
normalise() {
    local path=$1 absolute= seg
    [[ $path == /* ]] && absolute=/
    local -a stack=()
    local IFS=/
    set -f
    for seg in $path; do
        case $seg in
            ''|.) ;;
            ..)
                if (( ${#stack[@]} )) && [[ ${stack[-1]} != .. ]]; then
                    unset 'stack[-1]'
                elif [[ -z $absolute ]]; then
                    stack+=(..)
                fi ;;
            *) stack+=("$seg") ;;
        esac
    done
    set +f
    local out="$absolute${stack[*]}"
    echo "${out:-.}"
}

relative() {
    local from to common up=
    from=$(normalise "$1") to=$(normalise "$2")
    common=$from
    while [[ $to/ != "$common"/* && -n $common ]]; do
        common=${common%/*}
        up+=../
    done
    local rest=${to#"$common"}
    echo "$up${rest#/}"
}

for p in a/b/../c ./x/./y/ ../../a/.. /a/../../b a//b///c . '' '*/../?' /; do
    printf '%-14s -> %s\n' "'$p'" "$(normalise "$p")"
done
relative /srv/app/bin /srv/app/lib/x
relative /a/b/c /a/d
relative /same /same/deeper
