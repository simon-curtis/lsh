# declare -f prints these functions as bash does, and the printed text defines them again
# Functions written the way scripts usually are: one command per line, comments and blank lines.
f01_multiline()
{
    # a comment that bash drops
    local name=$1

    if [[ -z $name ]]
    then
        echo "no name" >&2
        return 1
    elif [[ $name == root ]]; then
        return 0
    fi

    for item in "$@"
    do
        echo "$item"
    done
}

f02_continuations() {
    make all &&
        make install ||
        echo failed
    ls |
        sort |
        uniq -c
}

f03_case_lines() {
    case "$1" in
        start)
            run
            ;;
        stop|halt)
            kill "$pid"
            ;;
        *)
            usage
            ;;
    esac
}

f04_patterns() {
    local path=${1//\//_} base=${2%\.*} ext=${2##*.}
    [[ $3 =~ ^a\.b$ ]] && echo match
    IFS=' ' read -r a b <<< "$line"
    cut -d' ' -f1 file
    echo "${x//[[:space:]]/}" "${pfx//\%/%%}"
}

f05_odd_names() {
    ns::inner() { :; }
    function c=d { :; }
}
function f06_assign=like { :; }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
