{
alias one='b c'; echo "${BASH_ALIASES[one]} ${!BASH_ALIASES[@]}"
BASH_ALIASES[two]='echo hi'; alias
BASH_ALIASES=([three]=r); alias
unset 'BASH_ALIASES[one]'; alias one
BASH_ALIASES['x y']=2; alias 'x y=3'; echo $?
unset BASH_ALIASES; BASH_ALIASES[four]=e; alias four; echo $?
hash -p /none/here foo; echo "${BASH_CMDS[foo]}"
BASH_CMDS[bar]=/none/there; hash -t bar
hash -r; echo "${#BASH_CMDS[@]}"
} 2>&1 | sed 's/^[^ ]*: line [0-9]*: //'
