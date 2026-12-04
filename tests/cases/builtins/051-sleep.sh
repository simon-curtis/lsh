# sleep accepts fractions and returns success
sleep 0.05; echo $?
sleep 0
echo done
sleep 0.01 && echo again
