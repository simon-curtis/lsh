# collecting matches in an array
touch log.3 log.1 log.2
logs=(log.*)
echo "${#logs[@]} first=${logs[0]} last=${logs[-1]}"
for l in "${logs[@]}"; do echo "${l#log.}"; done
