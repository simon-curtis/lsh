# print, fields, NF and $0
printf 'alpha beta gamma\none two\n\nlast\n' > f
awk '{print $1}' f
awk '{print $NF, NF}' f
awk '{print $2 $1}' f
awk '{print $(NF-1)}' f
awk '{print}' f
awk '{print $0}' f
awk '{print $1, $2; print $1 "-" $2}' f
echo 'a b c' | awk '{ i = 2; print $i, $(i+1), $i++, i }'
