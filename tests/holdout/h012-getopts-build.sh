# option parsing for a build script with getopts, including errors
usage() { echo "usage: build [-v] [-j N] [-t TARGET]... [-o DIR] files"; }

build() {
    local OPTIND=1 opt verbose=0 jobs=1 out=dist
    local -a targets=()
    while getopts ':vj:t:o:h' opt; do
        case $opt in
            v) verbose=$((verbose+1)) ;;
            j) jobs=$OPTARG
               [[ $jobs =~ ^[0-9]+$ ]] || { echo "bad jobs: $jobs"; return 2; } ;;
            t) targets+=("$OPTARG") ;;
            o) out=${OPTARG%/} ;;
            h) usage; return 0 ;;
            :) echo "missing argument for -$OPTARG"; return 2 ;;
            \?) echo "unknown option -$OPTARG"; usage; return 2 ;;
        esac
    done
    shift $((OPTIND - 1))
    (( ${#targets[@]} )) || targets=(native)
    echo "verbose=$verbose jobs=$jobs out=$out"
    echo "targets(${#targets[@]}): ${targets[*]}"
    echo "files($#):$(printf ' [%s]' "$@")"
}

for args in "-v -v -j4 -t linux -t win64 -o out/ a.c b.c" \
            "-vvj 8 -- -weird.c" \
            "-h" \
            "-j x" \
            "-t" \
            "-z" \
            "main.c -v" \
            ""; do
    echo "## build $args"
    build $args
    echo "-> $?"
done
build -o "my dir/" "file one.c"
