echo ${!EPOCH*} ${!FUNC*} ${!RAN*} ${!SEC*} ${!LINE*} ${!HIST*} ${!GROU*} ${!SHELLO*} ${!BASH_A*}
declare novalue; echo "[${!novalue*}]"
f() { echo ${!FUNC*}; }; f
declare -p | grep -E 'RANDOM|SECONDS|HISTCMD|BASHPID|LINENO'
declare -p | grep -E 'FUNCNAME|DIRSTACK|GROUPS|BASH_ARG'
set | grep -E '^(RANDOM|DIRSTACK|FUNCNAME|BASH_AL)'
compgen -v RAND; compgen -A arrayvar BASH_
export -p | grep OLDPWD; here=$PWD; cd /; [[ $(env | grep ^OLDPWD=) == "OLDPWD=$here" ]]; echo $?
