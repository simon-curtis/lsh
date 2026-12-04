# (( )) succeeds when the value is not zero
((1)); echo $?
((0)); echo $?
((5-5)); echo $?
((-1)); echo $?
i=0; ((i++)); echo $? $i
if ((i > 0)); then echo positive; fi
((i = 0))
