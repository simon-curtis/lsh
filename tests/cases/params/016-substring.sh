# ${x:offset:length}
x=0123456789
echo ${x:3}
echo ${x:3:4}
echo ${x:0:0}-
echo ${x: -3}
echo ${x:(-4):2}
echo ${x:2:-3}
echo "[${x:20}]"
echo "[${x:5:100}]"
