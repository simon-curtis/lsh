printf 'a\nb\n' > f1
printf 'c\nd\ne\n' > f2
sed -s -n '$=' f1 f2
sed -n '$=' f1 f2
sed -s 1d f1 f2
sed '1d' f1 f2
sed -n '$p' - f1 < f2
