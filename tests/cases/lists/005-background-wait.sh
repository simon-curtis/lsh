# wait finishes background jobs before continuing
{ sleep 0.05; echo bg > f; } &
wait
cat f
echo $?
