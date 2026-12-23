next() {
    getopts :abcde option "$@"
    echo "  $? $option $OPTIND [$OPTARG]"
}

declare -n reference=OPTIND
for change in 'OPTIND=1' 'OPTIND=0' 'OPTIND=-1' 'OPTIND=' 'OPTIND=01' 'OPTIND=2' 'OPTIND=3' 'OPTIND=9' 'OPTIND+=0' 'OPTIND+=1' '((OPTIND = 1))' 'printf -v OPTIND 1' 'read OPTIND <<< 1' 'for OPTIND in 1; do :; done' 'reference=1' 'declare OPTIND' 'declare OPTIND=1' 'export OPTIND' 'export OPTIND=1' 'unset OPTIND' 'OPTIND=1 :' 'OPTIND=2 :' 'OPTIND=1 eval :' 'OPTIND=1 /bin/true' '(OPTIND=1)' 'OPTIND=1; OPTIND=2'; do
    echo "$change"
    OPTIND=1
    next -abc -de
    eval "$change"
    next -abc -de
    next -abc -de
    next -abc -de
done

echo 'function without a local'
restart() { OPTIND=1; }
OPTIND=1
next -abc
restart
next -abc

echo 'function with a local that sets the global'
reach() { declare -g OPTIND=1; }
OPTIND=1
next -abc
reach
next -abc

echo 'temporary for a function'
pair() { next -cde; next -cde; }
OPTIND=1
next -abc
OPTIND=1 pair
next -abc

echo 'temporary for getopts'
OPTIND=1
next -abc
OPTIND=1 getopts abc option -abc
echo "$option"
next -abc

echo 'going back'
OPTIND=1
for turn in 1 2 3 4 5; do next -a -bc -de; done
OPTIND=2
for turn in 1 2 3 4; do next -a -bc -de; done
