BASH_ARGV0=hello; echo "$0 $BASH_ARGV0"
f() { local BASH_ARGV0=inner; echo "$0"; }; f
(BASH_ARGV0=sub; echo "$0"); echo "$0"
read BASH_ARGV0 <<< given; echo "$0"
printf -v BASH_ARGV0 made; echo "$0 ${@:0}"
BASH_ARGV0=tmp eval 'echo "$0"'
unset BASH_ARGV0; BASH_ARGV0=ordinary; echo "$0 $BASH_ARGV0"
BASH_SUBSHELL=3; echo "$BASH_SUBSHELL $(echo "$BASH_SUBSHELL")"; (echo "$BASH_SUBSHELL"; (echo "$BASH_SUBSHELL"))
HISTCMD=5; echo "$HISTCMD"
[[ $BASH_MONOSECONDS == +([0-9]) ]]; echo $?
echo "${BASH_EXECUTION_STRING-unset}"
