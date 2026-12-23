clear() { unset x; echo "${x-unset}"; }
middle() { local x=2; clear; echo "${x-unset}"; }
x=1
middle; echo "$x"
shopt -s localvar_unset
middle; echo "$x"
own() { local -i x=3; unset x; x=1+1; echo "$x"; }
own; echo "$x"
