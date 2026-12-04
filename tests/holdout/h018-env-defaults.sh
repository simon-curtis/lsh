# configuration from environment variables with parameter defaults
unset NAME REGION DEBUG REPLICAS
: "${NAME:=service}"
REGION=""
echo "a=${REGION:-eu-west} b=${REGION-eu-west}|"
echo "c=${REGION:+set} d=${REGION+set}"
echo "e=${DEBUG:-off} f=${DEBUG-}| g=${DEBUG:+on}|"
echo "NAME=$NAME"
: ${REPLICAS:=$((2 + 3))}
echo "REPLICAS=$REPLICAS"

require() {
    local var
    for var; do
        if [ -z "${!var:-}" ]; then
            echo "missing: $var"
            return 1
        fi
        echo "have: $var=${!var}"
    done
}
require NAME REPLICAS REGION || echo "require failed"
export NAME REPLICAS
"$BASH" -c 'echo "child sees ${NAME} ${REPLICAS} ${REGION-nothing}"'
NAME=override "$BASH" -c 'echo "child sees $NAME"'
echo "parent still $NAME"
export -n NAME
"$BASH" -c 'echo "after unexport: ${NAME:-gone}"'
( : "${MUST_EXIST:?not provided}"; echo "not reached" )
echo "subshell status $(( $? != 0 ))"
(set -u; echo "$UNDEFINED_THING"; echo no) || echo "nounset caught"
echo "args default: ${1:-first} ${#}"
set -- one two
echo "args default: ${1:-first} ${3:-third} ${#}"
${CMD:-echo} "command from default"
