# break and continue outside a loop only report it, and a function or a compound subshell is outside the loop around it.
report() { sed 's/^.*line [0-9]*: //'; }
{
break
echo "break $?"
continue 2
echo "continue $?"
break bad
echo "bad $?"
f() { "$@"; echo "in $?"; }
for item in 1 2; do f break; echo "after $item"; done
for item in 1 2; do f continue 0; echo "after $item"; done
for item in 1 2; do f eval break; echo "after $item"; done
echo 'break; echo sourced' > sourced.sh
f . ./sourced.sh
} 2>&1 | report
for item in 1 2; do (break; echo "subshell $?"); echo "after $item"; done 2>&1 | report
for item in 1 2; do (while :; do break 2; done; echo "inner $?"); done 2>&1 | report
for item in 1 2; do echo | { continue; echo "stage $?"; }; done 2>&1 | report
for item in 1 2; do { break; echo "job $?"; } & wait; done 2>&1 | report
for item in 1 2; do value=$(break; echo no); echo "capture $? $value"; done 2>&1 | report
for item in 1 2; do echo | break; echo "simple $?"; done 2>&1 | report
