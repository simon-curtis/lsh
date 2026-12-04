# true false and :
: ignored $((x=1)) > created
echo $x; [ -f created ] && echo made
true ignored; echo $?
false ignored; echo $?
: ; echo $?
while :; do break; done
false
