# pick line ranges from generated data
seq 1 20 > n
head -n 3 n | paste -sd' ' -
tail -n 3 n | paste -sd' ' -
head -n -17 n | paste -sd' ' -
tail -n +18 n | paste -sd' ' -
head -n 10 n | tail -n 2 | paste -sd' ' -
sed -n '5,7p' n | paste -sd' ' -
seq 1 20 | grep -c 1
seq 10 10 50 | tac | paste -sd, -
seq 1 6 | paste - - -
seq -f 'item-%02g' 3
{ read -r first; read -r second; echo "$first+$second"; head -n 2; } < n
sum=0
while read -r v; do
    sum=$((sum + v))
    (( sum > 50 )) && break
done < n
echo "crossed at v=$v sum=$sum"
line_no() { sed -n "${1}p" n; }
echo "$(line_no 13)"
mid=$(( $(wc -l < n) / 2 ))
echo "middle: $(line_no $mid) $(line_no $((mid+1)))"
seq 5 | tee copy1 copy2 | wc -l | tr -d ' '
cat copy1 copy2 | wc -l | tr -d ' '
seq 3 | tee -a copy1 >/dev/null
paste -sd' ' copy1
seq 1000 | wc -c | tr -d ' '
