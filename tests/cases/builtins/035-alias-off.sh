# without expand_aliases a script does not expand aliases
alias hi='echo hello'
hi 2>/dev/null
echo $?
alias hi >/dev/null && echo defined
