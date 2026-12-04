# writing to a closed descriptor fails
exec 3>f
echo a >&3
exec 3>&-
{ echo b >&3; } 2>/dev/null; echo $?
cat f
{ echo c >&-; } 2>/dev/null; echo $?
read -r x <&- 2>/dev/null; echo $?
