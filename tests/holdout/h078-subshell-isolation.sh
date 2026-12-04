# changes in subshells do not leak to the parent
x=parent
mkdir work
(
    x=child
    cd work || exit
    touch made-here
    set -e
    shopt -s nullglob
    f() { echo only-here; }
    f
    exit 3
)
echo "rc=$? x=$x"
echo nomatch-*
declare -F f >/dev/null || echo "f not defined here"
[ -e work/made-here ] && echo "file persists"
[ -e made-here ] || echo "cwd unchanged"

y=1
{ y=2; }
echo "group y=$y"
echo x | { read -r y; echo "pipe y=$y"; }
echo "after pipe y=$y"
y=$( y=9; echo $y )
echo "cmdsub y=$y"

depth=0
( ((depth++)); ( ((depth++)); echo "inner $depth"; ); echo "middle $depth" )
echo "outer $depth"

trap 'echo parent-exit' EXIT
(echo in-sub)
v=$(trap 'echo sub-exit' EXIT; echo body)
echo "$v" | tr '\n' ' '; echo
arr=(1 2)
(arr+=(3); echo "${arr[@]}")
echo "${arr[@]}"
IFS=,
(unset IFS; echo "${arr[*]}")
echo "${arr[*]}"
