echo $BASH_COMMAND; echo "$BASH_COMMAND" a b; x=$BASH_COMMAND; echo "$x"
f() { echo "$BASH_COMMAND"; }; f 1 2
echo $(echo $BASH_COMMAND) z
trap 'echo "$BASH_COMMAND $LINENO $BASH_TRAPSIG"' ERR
false
(exit 3)
[[ a == b ]]
((0))
fails() { false; }

fails
fails | false
trap - ERR; trap 'echo "$BASH_COMMAND $BASH_TRAPSIG"; trap - ERR' EXIT
BASH_COMMAND=7; echo $BASH_COMMAND
export BASH_COMMAND; env | grep -c ^BASH_COMMAND=
unset BASH_COMMAND; echo "[$BASH_COMMAND]"; BASH_COMMAND=7; echo $BASH_COMMAND
echo "${BASH_TRAPSIG-unset}"
