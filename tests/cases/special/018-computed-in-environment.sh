# a child shell computes these even when it inherits a value
unset RANDOM LINENO BASHPID SECONDS GROUPS
RANDOM=q LINENO=q BASHPID=q SECONDS=1000 GROUPS=q
export RANDOM LINENO BASHPID SECONDS GROUPS
"$BASH" -c '
for name in RANDOM LINENO BASHPID GROUPS; do [[ ${!name} == q ]]; echo "$name $?"; done
((SECONDS >= 1000 && SECONDS < 1100)); echo $?
unset RANDOM; echo "[$RANDOM]"; RANDOM=5; echo "$RANDOM"'
echo "$RANDOM"
