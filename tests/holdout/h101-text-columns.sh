# slice fixed-width and delimited text with cut, paste and rev
cat > fixed <<'EOF'
AB123 Berlin    0042
CD456 Oslo      0007
EF789 Reykjavik 1200
EOF
cut -c1-5 fixed
cut -c7-15 fixed | sed 's/ *$//' | paste -sd/ -
cut -c17- fixed | sed 's/^0*//'
while read -r code city amount; do
    echo "${city}:${code:2}:$((10#$amount))"
done < fixed
cut -c1-2 fixed > c1
cut -d' ' -f1 fixed | cut -c3- > c2
paste c1 c2 | tr '\t' '-'
paste -d, c1 c2 fixed | head -n 1
printf '1\n2\n3\n4\n5\n' | paste -d: - -
rev fixed | cut -c1-4 | rev
tac fixed | head -n 1
printf 'k1=v1;k2=v2;k3=v=3\n' | tr ';' '\n' | cut -d= -f2-
printf 'a,b,c\nnodelim\n' | cut -d, -f2
printf 'a,b,c\nnodelim\n' | cut -d, -s -f1,3
head -c 11 fixed; echo
tail -c 5 fixed
tail -n +3 fixed | wc -c | tr -d ' '
nl -s': ' fixed | tr -s ' '
