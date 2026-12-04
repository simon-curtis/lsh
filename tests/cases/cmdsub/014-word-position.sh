# a substitution can be the command name or part of it
$(echo echo) from-sub
c=$(echo 'printf %s\n'); $c x y
pre$(echo "")fix 2>/dev/null; echo $?
x=$(echo)y; echo "[$x]"
