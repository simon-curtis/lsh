( complete -W x foo ); complete -p foo
( alias zz=1 ); alias zz
( hash -p /bin/true tt ); hash -t tt
( trap "echo t" USR1 ); trap -p USR1
( enable -n echo ); type -t echo
( f(){ :; } ); type -t f
