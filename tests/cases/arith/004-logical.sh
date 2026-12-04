# && || ! with short circuit
echo $((1&&2)) $((0||3)) $((!5)) $((!0)) $((!!7))
n=0
echo $((0 && (n=1))) $n
echo $((1 || (n=2))) $n
echo $((1 && (n=3))) $n
