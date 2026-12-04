# starting a background job succeeds and plain wait returns zero
false &
echo $?
wait
echo $?
(exit 5) &
wait
echo $?
