short() { sed 's/.*line [0-9]*: //'; }
(exec -a other "$BASH" -c 'echo "$0"')
(exec -aother "$BASH" -c 'echo "$0"')
(exec -la other "$BASH" -c 'echo "$0"; shopt login_shell')
(exec -- echo plain)
(export given=1; exec -c env) | grep given
(export given=1; exec env) | grep given
(exec missing-command; echo unreached) 2>&1 | short
(exec -a) 2>&1 | short
(exec -x) 2>&1 | short
(shopt -s execfail; exec missing-command; echo "$?") 2>&1 | short
mkdir bin
printf 'echo "${0##*/bin/} $1"\n[[ $0 == /* ]] && echo absolute\n' > bin/script
chmod +x bin/script
PATH=$PWD/bin:$PATH
script one
