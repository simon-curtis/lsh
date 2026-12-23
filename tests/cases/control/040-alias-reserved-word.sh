# an alias may start with a reserved word or stand for one
shopt -s expand_aliases
alias check='if true; then' repeat='while read -r word; do' not='!' open='{ ' if='echo if'
check echo checked; fi
echo word | repeat echo "$word"; done
not true; echo $?
open echo inside; }
if replaced
