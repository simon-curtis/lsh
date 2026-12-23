# where a computed variable is unset decides what is left of it
for name in RANDOM SECONDS LINENO EPOCHSECONDS BASHPID; do
  (
    echo "== $name"
    shown() { echo "$1 ${!name+set}"; }
    hidden() { local "$name"; shown local; printf -v "$name" abc; declare -p "$name"; unset "$name"; shown unset-local; }
    hidden
    shown after-local
    (unset "$name"; shown in-subshell)
    shown after-subshell
    ignored=$(unset "$name")
    shown after-substitution
    unset "$name" &
    wait
    shown after-job
    unset -n "$name"
    shown not-a-reference
    outer() { local "$name=3"; inner; shown outer; }
    inner() { unset "$name"; shown inner; }
    outer
    shown after-inner
    unset "$name"
    shown unset
    (shown subshell)
    echo "$(shown substitution)"
    shown pipe | cat
    again() { shown in-function; local "$name=7"; echo "${!name}"; }
    again
    shown after-function
  )
done
f() { unset RANDOM; echo "[${RANDOM+set}]"; unset RANDOM; echo "[${RANDOM+set}]"; }
(RANDOM=77 f; echo "[${RANDOM+set}]")
g() { echo "$RANDOM $SECONDS"; }
RANDOM=77 SECONDS=abc g
echo "${RANDOM+set} $SECONDS"
h() { declare -g RANDOM; }
h
echo "${RANDOM+set}"
declare -n reference=RANDOM
unset reference
echo "[$RANDOM]"
declare -i number=1
j() { local number=2+3; declare -p number; }
j
