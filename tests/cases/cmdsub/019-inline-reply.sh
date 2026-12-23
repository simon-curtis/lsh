# ${| command; } gives the value the command leaves in REPLY, a local variable, and leaves its output alone
REPLY=outside
result=${| REPLY=5; }; echo "$result $REPLY"
result=${| echo "printed [$REPLY]"; REPLY=6 other=7; }; echo "$result $REPLY $other"
result=${| REPLY=$'lines\n\n'; }; echo "[$result]"
f() { local REPLY=inner; echo ${| REPLY=2; } "$REPLY"; }; f; echo "$REPLY"
IFS=:; printf '<%s>' ${| REPLY=c:d; } "${| REPLY=c:d; }"; echo
g() { result=${| REPLY=1; }; }; declare -f g
