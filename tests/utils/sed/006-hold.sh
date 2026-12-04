printf '1\n2\n3\n' > f
sed -n '1!G;h;$p' f
sed 'x;$!d' f
sed -n 'H;${x;s/\n/,/g;p}' f
sed '1h;2g' f
sed 'G' f
