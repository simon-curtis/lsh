# aliases expand in scripts with expand_aliases
shopt -s expand_aliases
alias hi='echo hello'
alias two='echo a; echo b'
hi world
two
\hi 2>/dev/null; echo $?
unalias hi
hi 2>/dev/null; echo $?
alias pre='echo ' val='VALUE'
pre val
