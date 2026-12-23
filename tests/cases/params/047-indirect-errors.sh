filtered() { "$@" 2>&1 | sed 's/^.*line [0-9]*: //'; }
show() {
    echo ${!unset_one} not shown; echo not shown
    echo "next $?"
    echo ${!unset_one-default}
    empty=; echo ${!empty}
    spaced='a b'; echo ${!spaced}
    echo ${!list[0]}
    echo "[${!1}] [${!1-default}] $?"
    set -- a b; echo ${!@}
    echo "end $?"
}
filtered show
filtered eval 'braced() { echo ${1} $1 ${10} ${#} $# ${@} "$*"; }; declare -f braced'
set -- x y
echo $1{a,b} ${1}{a,b}
