trap 'echo "[$BASH_COMMAND]"' DEBUG
quiet() { trap -p DEBUG; echo quiet; }
quiet
renews() { trap 'echo "new $BASH_COMMAND"' DEBUG; echo renewed; }
renews
echo after
trap 'echo "$1 $LINENO $FUNCNAME"' DEBUG
traced() {
echo traced
}
declare -ft traced
traced zz
set -T
quiet
(echo inside)
set +T; trap 'exit 4' DEBUG
echo no
