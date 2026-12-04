# unset removes variables and succeeds for unknown names
a=1 b=2
unset a b nope; echo $? "[${a-u}${b-u}]"
f=var; f() { :; }
unset -v f; echo "[${f-u}]"; type -t f
export x=1; unset x; printenv x; echo $?
unset 'bad name' 2>/dev/null; echo $?
