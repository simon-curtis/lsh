seq 5 > f
sed -n 2p f
sed -n '2,4p' f
sed -n '$p' f
sed '3d' f
sed -n '/[24]/p' f
sed '2!d' f
sed -n 's/3/three/p' f
sed p f | head -n 4
