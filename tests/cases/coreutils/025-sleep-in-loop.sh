# a polling loop with sleep
( sleep 0.05; touch ready ) &
i=0
while [ ! -e ready ] && [ $i -lt 50 ]; do sleep 0.02; i=$((i+1)); done
wait
[ -e ready ] && echo ready
