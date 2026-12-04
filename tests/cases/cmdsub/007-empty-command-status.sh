# a command line that is only an empty substitution keeps its status
$(exit 6); echo $?
$(false) ; echo $?
`true`; echo $?
e=; $e; echo $?
