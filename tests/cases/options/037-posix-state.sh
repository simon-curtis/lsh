shopt -s expand_aliases
unset POSIXLY_CORRECT
set -o posix
shopt -o posix
echo "$POSIXLY_CORRECT $SHELLOPTS"
shopt shift_verbose expand_aliases inherit_errexit
set +o posix
echo "${POSIXLY_CORRECT-unset} $SHELLOPTS"
POSIXLY_CORRECT=
shopt -o posix
unset POSIXLY_CORRECT
shopt -o posix
within() { local POSIXLY_CORRECT=1; shopt -o posix; }
within
shopt -o posix
"$BASH" --posix -c 'shopt -o posix; echo "$POSIXLY_CORRECT"'
"$BASH" -o posix -c 'shopt -o posix; echo "$POSIXLY_CORRECT"'
POSIXLY_CORRECT=1 "$BASH" -c 'shopt -o posix; echo "$POSIXLY_CORRECT"'
echo 'echo sourced' > part
"$BASH" --posix -c '. ./part; . part; echo unreached' 2> /dev/null
echo "$?"
readonly POSIXLY_CORRECT
{ set -o posix; echo "$?"; } 2>&1 | sed 's/.*line [0-9]*: //'
shopt -o posix
