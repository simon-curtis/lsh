# command and builtin skip functions
cd() { echo fake-cd; }
mkdir d
cd d
builtin cd d && echo "${PWD##*/}"
command cd .. && [ -d d ] && echo back
printf() { builtin printf 'wrapped:'; builtin printf "$@"; }
printf '%s\n' z
command printf '%s\n' z
builtin cat 2>/dev/null; echo $?
command; echo $?
