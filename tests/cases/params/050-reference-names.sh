declare -n r
for r in p q; do r=5$r; echo "${!r}"; done; declare -p p q r
for r in 1; do echo no; done 2>/dev/null; echo $?
for r in a b[1]; do r=2; done; declare -p a b
declare -n r=x; x=5
[[ -R r ]]; echo $?; [[ -R x || ! -R r ]]; echo $?; [[ -R none ]]; echo $?
test -R r; echo $?; [ ! -R r ]; echo $?; [ r -a -R r ]; echo $?
declare -n unnamed; [[ -R unnamed ]]; echo $?
