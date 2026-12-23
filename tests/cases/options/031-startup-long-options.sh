# long options come first and take one dash or two
name=${BASH##*/}
name=${name%.exe}
check() {
    echo "== $*"
    "$BASH" "$@" 2>&1 < /dev/null | sed "s|$BASH|SHELL|g; s|$name:|SHELL:|g; s|$name \[|SHELL [|; 3q"
    echo "status ${PIPESTATUS[0]}"
}
echo 'echo profile' > .bash_profile
check -login -c 'shopt login_shell'
check --login -c 'shopt login_shell'
check +l -c 'shopt login_shell'
check --login --noprofile -c 'shopt login_shell'
check -norc -noprofile -c 'echo ran'
check --debug --noediting --posix -c 'echo ran'
"$BASH" --verbose -c 'shopt -o verbose' 2> /dev/null
check --rcfile missing -c 'echo ran'
check --norc -- -c
check --norc - -c
for order in '--help' '--help --version' '--version --help' '--help -Z' '-help'; do
    "$BASH" $order 2> /dev/null | grep -c '^Usage:\|--rcfile$'
    echo "status ${PIPESTATUS[0]}"
done
"$BASH" --version -Z | grep -c 5.3
"$BASH" -version -c 'echo ran' | grep -c ran
