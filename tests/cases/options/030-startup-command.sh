# the command is the first operand, wherever -c stands among the options
name=${BASH##*/}
name=${name%.exe}
check() {
    echo "== $*" | sed "s|echo .* :|COMMAND|"
    "$BASH" "$@" 2>&1 < /dev/null | sed "s|$BASH|SHELL|g; s|$name:|SHELL:|g; s|$name \[|SHELL [|"
    echo "status ${PIPESTATUS[0]}"
}
named='echo "$0 [$#][$*]"; [[ $- == *e* ]] && echo errexit; shopt extglob || :'
check -c "$named" name one -x
check -c "$named" -- one
check -c "$named" --login
check -c "$named" -e
check -c -e "$named" name
check -ec "$named" name
check -ce "$named" name
check -c -- "$named" name -x
check -c - "$named" name
check -cc "$named" name
check +c "$named" name
check -c -c "$named" name
check -oc errexit "$named" name
check -c -o errexit +e "$named" name
check -oO errexit extglob -c "$named" name
check -c -O extglob "$named" name
check -O extglob +O extglob -c "$named" name
check + -c "$named" name
check -cs "$named" name one
check -c ''
check -c '' name
check -c 'case $- in *c*s*) echo both;; esac' -s
check -cs 'case $- in *c*s*) echo both;; esac'
check -O login_shell -c 'shopt login_shell'
check +O login_shell -lc 'shopt login_shell'
check -O restricted_shell -c 'shopt restricted_shell'
