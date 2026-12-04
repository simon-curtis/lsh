# while loop and its status
i=0
while [ $i -lt 3 ]; do echo $i; i=$((i+1)); done
echo status=$?
while false; do :; done; echo $?
i=0; while ((i<2)); do ((i++)); false; done; echo $?
