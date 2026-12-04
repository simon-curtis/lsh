seq 10 > f
sed -n '3,/7/p' f
sed -n '/2/,/4/p' f
sed -n '0,/1/p' f
sed -n '1,/1/p' f
sed -n '2,+2p' f
sed -n '1~3p' f
sed -n '5,~4p' f
sed -n '8,3p' f
sed -n '$!{$!p}' f | tail -n 2
