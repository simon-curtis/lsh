# a mkdir lock with trap cleanup
with_lock() (
  mkdir lock 2>/dev/null || { echo "busy"; exit 75; }
  trap 'rmdir lock; echo released' EXIT
  "$@"
)
job() { echo "working $1"; with_lock echo nested; echo "nested status $?"; }
with_lock job 1
echo $?
[ -d lock ] || echo unlocked
with_lock false; echo $?
