# until loop runs while the condition fails
n=3
until [ $n -eq 0 ]; do echo $n; n=$((n-1)); done
until true; do echo never; done; echo $?
n=0; until ((++n == 3)); do :; done; echo $n
