# a seed gives RANDOM bash's sequence, and SECONDS counts from the value it is given
for seed in 5 0 -3 1+1 2147483647 4294967296; do RANDOM=$seed; echo "$seed: $RANDOM $RANDOM $RANDOM"; done
RANDOM=5; ((RANDOM=7)); echo $RANDOM
read -r RANDOM <<< 9; echo $RANDOM
RANDOM=5; echo $((RANDOM % 100)) $((RANDOM + RANDOM))
(RANDOM=5; echo $RANDOM)
first=$(echo $RANDOM$RANDOM); second=$(echo $RANDOM$RANDOM)
[[ $first != "$second" ]]; echo "subshells differ: $?"
[[ $SRANDOM$SRANDOM != "$SRANDOM$SRANDOM" ]]; echo "SRANDOM varies: $?"
SECONDS=100; ((SECONDS >= 100 && SECONDS < 105)); echo "set: $?"
(SECONDS=500; ((SECONDS >= 500))); echo "in a subshell: $?"
SECONDS+=50; ((SECONDS >= 150 && SECONDS < 155)); echo "added to: $?"
((SECONDS = 0)); ((SECONDS < 5)); echo "reset: $?"
