# n>&m and n<&m duplicate descriptors
echo data > in
exec 3< in 4> out
read -r v <&3
echo "got $v" >&4
exec 3<&- 4>&-
cat out
{ echo to-err 1>&2; } 2>&1
