division='echo $((1/0))'
(eval "$division"; echo alive) 2> /dev/null; echo "eval $?"
held=$(eval "$division"; echo alive) 2> /dev/null; echo "capture $? [$held]"
eval "$division" 2> /dev/null | cat; echo "stage $?"
{ eval "$division"; echo alive; } 2> /dev/null | cat
{ eval "$division"; echo alive; } 2> /dev/null & wait $!; echo "job $?"
call() { eval "$division"; echo alive; }
(call; echo alive) 2> /dev/null; echo "function $?"
(eval "(eval '$division'; echo alive); echo 'outer goes on $?'"; echo alive) 2> /dev/null
(eval 'echo ${!missing}'; echo alive) 2> /dev/null; echo "indirect $?"
(text=abc; echo ${text:0:-9}; echo alive) 2> /dev/null; echo "slice $?"
eval "$division" 2> /dev/null; echo "outside a subshell $?"
long() { text=abc; echo ${text:0:-9}; echo alive; }
long 2> /dev/null; echo alive
echo "next line $?"
