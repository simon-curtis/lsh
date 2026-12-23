next() {
    getopts abcdepqxyz option "$@"
    echo "  $? $option $OPTIND"
}

inner() {
    local OPTIND=1 flag
    getopts xy flag -xy
    echo "inner $flag"
}
set -- -ab
while getopts ab option; do
    echo "outer $option"
    inner
done

parse() {
    local OPTIND option
    while getopts xyz: option; do
        echo "  parse $option $OPTIND $OPTARG"
    done
}
OPTIND=1
set -- -abc -d
while getopts abcd option; do
    echo "outer $option $OPTIND"
    parse -x -yz value
done

for form in 'local OPTIND' 'local OPTIND=1' 'declare OPTIND' 'typeset OPTIND=1' 'local OPTIND; OPTIND=1' 'local OPTIND=2' 'local OPTIND; unset OPTIND'; do
    echo "$form"
    eval "own() { $form; next -xyz -pq; next -xyz -pq; return 3; }"
    OPTIND=1
    next -abc -de
    own
    next -abc -de
    own
    next -abc -de
    next -abc -de
done

echo 'local without getopts'
quiet() { local OPTIND; }
OPTIND=1
next -abc
quiet
next -abc

echo 'local after getopts'
late() {
    next -xyz
    local OPTIND
    next -xyz
    next -xyz
}
OPTIND=1
next -abc
late
next -abc

echo recursive
descend() {
    local OPTIND depth=$1
    next -xyz
    [ "$depth" -gt 0 ] && descend $((depth - 1))
    next -xyz
}
OPTIND=1
next -abc
descend 2
next -abc

echo 'nested without its own'
borrow() { next -xyz; }
lend() {
    local OPTIND
    next -xyz
    borrow
    next -xyz
}
OPTIND=1
next -abc
lend
next -abc

echo 'no local'
OPTIND=1
next -abc
borrow
next -abc

echo 'callee unsets the local'
drop() { unset OPTIND; }
dropped() {
    local OPTIND
    next -xyz
    drop
}
OPTIND=1
next -abc
dropped
next -abc

echo subshells
OPTIND=1
next -abc
(descend 0)
echo "$(descend 0)"
(OPTIND=1; next -abc)
next -abc
