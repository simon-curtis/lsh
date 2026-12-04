# offset and length are arithmetic expressions
x=abcdefgh; i=2
echo ${x:i:i+1}
echo ${x:$i}
echo ${x:i*2:1}
echo ${x:1?2:3:2}
echo ${x:${#x}-2}
