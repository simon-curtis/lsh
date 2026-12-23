show() { echo "$1: $option $OPTIND ${OPTARG-unset}"; }

helper() {
    local OPTIND OPTARG
    getopts x: option -xvalue
    show helper
    getopts :x: option -qx
    show helper
}
getopts :a:b option -zba argument
show outer
helper
getopts :a:b option -zba argument
show outer
helper
getopts :a:b option -zba argument
show outer
getopts :a:b option -zba argument
echo $?
show outer

flag() { getopts ab option -a; show flag; }
hide() {
    local OPTIND OPTARG=mine
    flag
    show hide
}
OPTARG=global
hide
echo "$OPTARG"

noisy() { local OPTIND; getopts x: option -qx; show noisy; getopts x: option -qx; show noisy; }
OPTIND=1
getopts a option -za
show outer
noisy
getopts a option -za
show outer

OPTIND=1
set -- -abc
getopts abc option
show set
set --
getopts abc option
show none
set -- -abc
getopts abc option
show again
