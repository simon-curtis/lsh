# reuse getopts across subcommands with OPTIND reset
parse_common() {
    local opt
    while getopts 'ab:c' opt "$@"; do
        case $opt in
            a) echo "  flag a" ;;
            b) echo "  b=$OPTARG" ;;
            c) echo "  flag c" ;;
            *) echo "  invalid (opt=$opt arg=${OPTARG-unset})"; return 1 ;;
        esac
    done
    echo "  OPTIND=$OPTIND"
}
run() {
    echo "args: $*"
    OPTIND=1
    parse_common "$@" 2>/dev/null || { echo "  failed"; return; }
    local -a rest=("${@:OPTIND}")
    echo "  rest(${#rest[@]}): ${rest[*]}"
}
run -a -b one two three
run -ac -bvalue x
run -cab 'spaced value' -- -a
run - -a
run plain -a
run -b
run -z
run -a -a -a
set -- -v -n 3 -v file
verbosity=0 count=1
OPTIND=1
while getopts 'vn:' o; do
    case $o in
        v) ((verbosity++)) ;;
        n) count=$OPTARG ;;
    esac
done
shift $((OPTIND-1))
echo "verbosity=$verbosity count=$count left=$*"
getopts 'x' o; echo "exhausted status=$? o=$o"
