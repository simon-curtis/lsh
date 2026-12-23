# unset makes each computed variable an ordinary one, for good
names="RANDOM SRANDOM SECONDS LINENO EPOCHSECONDS EPOCHREALTIME BASHPID BASH_SUBSHELL BASH_ARGV0 DIRSTACK GROUPS FUNCNAME"
state() { printf '%s' "${!1-unset}"; }
for name in $names; do
  unset "$name"
  echo "$name: $? [$(state "$name")] ($(state "$name"))"
  declare -p "$name" 2>/dev/null || echo "undeclared"
  printf -v "$name" abc
  : ; declare -p "$name"
  ( unset "$name"; state "$name"; printf -v "$name" inner; echo " ${!name}" )
  echo "${!name}"
  unset "$name"
  declare -i "$name=2+3"
  export "$name"
  declare -p "$name"
  env | grep "^$name="
done
unset RANDOM
echo $((RANDOM + 1)) $((RANDOM = 4)) $((RANDOM++)) $RANDOM
RANDOM=(3 4)
declare -p RANDOM
unset SECONDS
SECONDS=abc
echo "$SECONDS"
pushd / >/dev/null
echo "$DIRSTACK"
dirs | wc -l
