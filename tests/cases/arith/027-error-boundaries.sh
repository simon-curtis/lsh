# arithmetic commands name themselves in errors, and boundaries stop an abandoned line
(( 1/0 )); echo after-arith-command
let 1/0; echo after-let
a=(1 2); echo ${a[1/0]}; echo after-subscript
( echo $((1/0)); echo in-subshell ); echo after-subshell $?
v=$(echo $((1/0)); echo in-cmdsub); echo "after-cmdsub [$v]"
eval 'echo $((1/0)); echo in-eval'; echo after-eval
echo ${x:$((1/0))}; echo after-offset
[[ $((1/0)) ]]; echo after-cond
echo $(( 1/0 )) | cat; echo after-pipe
echo "status $?"
echo end
