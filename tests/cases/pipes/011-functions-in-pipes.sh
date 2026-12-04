# functions as pipeline stages
gen() { printf '%s\n' "$@"; }
prefix() { while read -r l; do echo "$1$l"; done; }
gen c a b | sort | prefix '- ' | prefix '> '
gen x | prefix "" ; echo $?
