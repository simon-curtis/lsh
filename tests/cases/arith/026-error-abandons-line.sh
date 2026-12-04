# an arithmetic error in an expansion abandons the command line, up to eval, a subshell or the next line
echo $((1/0)); echo same-line
echo next-line
f() { echo $((2+)); echo in-f; }; f; echo after-f
echo line4
g() { echo $((1/0)); echo in-g; }
g
echo after-g
for i in 1 2; do echo "i=$i $((i/0))"; done; echo after-loop
x=$((1/0)); echo after-assign
echo ${unset_var?oops}; echo after-param
(( 1/0 )); echo after-arith-command
let 1/0; echo after-let
echo end
