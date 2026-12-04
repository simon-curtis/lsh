# under set -e a (( )) with value 0 ends the script
set -e
i=1
((i--))
echo still $i
((i++))
echo not-reached
