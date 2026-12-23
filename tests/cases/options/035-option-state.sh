for option in $(set -o | cut -d' ' -f1 | cut -f1); do
    case $option in
        errexit | noexec | xtrace | verbose | onecmd) continue ;;
    esac
    set -o "$option"
    shopt -o "$option"
    set +o "$option"
    shopt -o "$option"
done
set -o braceexpand -o hashall -o interactive-comments
echo "$SHELLOPTS"
set -bkpPTE
echo "$-" | tr -d is
set +bkpPTE
set -o vi
set -o emacs
echo "$SHELLOPTS"
set +o emacs
set +B
echo {one,two}
set -B
IGNOREEOF=3
shopt -o ignoreeof
unset IGNOREEOF
(set -f; echo "$SHELLOPTS")
declare -p SHELLOPTS
within() { local -; set -u; echo "$SHELLOPTS"; }
within
echo "$SHELLOPTS"
{
    unset SHELLOPTS; echo "$?"
    set -eZ; echo "$?"
    set +h; hash; echo "$?"; set -h
    set -o missing; echo "$?"
} 2>&1 | sed 's/.*line [0-9]*: //'
export SHELLOPTS BASHOPTS
shopt -s nullglob
set -u
"$BASH" -c 'echo "$-"; echo "$SHELLOPTS"; echo "$BASHOPTS"; shopt nullglob' | tr -d r
env -u BASHOPTS SHELLOPTS=noglob:other "$BASH" -c 'echo * "$SHELLOPTS"'
set -- one two
set -
echo "$@"
set - three
echo "$@"
