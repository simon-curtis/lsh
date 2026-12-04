# local -A inside a function
f() { local -A seen; for a; do [[ -n ${seen[$a]} ]] && continue; seen[$a]=1; printf '%s ' "$a"; done; echo; }
f x y x z y x
declare -p seen 2>/dev/null; echo $?
f a a; echo $?
