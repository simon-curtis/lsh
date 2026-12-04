# multi-key sorting of delimited records
cat > emp <<'EOF'
smith:eng:120:2019
jones:ops:95:2021
brown:eng:135:2017
davis:ops:95:2015
evans:eng:120:2022
frank:hr:80:2020
EOF
echo "# salary desc, name asc"
sort -t: -k3,3nr -k1,1 emp
echo "# dept then year"
sort -t: -k2,2 -k4,4n emp | cut -d: -f1,2,4 | tr ':' ' '
echo "# unique depts"
cut -d: -f2 emp | sort -u
sort -t: -k2,2 -u emp | cut -d: -f1
echo "# reverse"
sort -r emp | head -n 2
echo "# check"
sort -c emp 2>/dev/null; echo "sorted? $?"
sort emp | sort -c; echo "sorted? $?"
total=0
declare -A dept_total dept_n
while IFS=: read -r name dept sal year; do
    (( dept_total[$dept] += sal, dept_n[$dept]++, total += sal ))
done < emp
for d in eng hr ops; do
    echo "$d avg=$(( dept_total[$d] / dept_n[$d] )) n=${dept_n[$d]}"
done
echo "total=$total"
printf '10\n9\n2\n33\n' | sort | paste -sd' ' -
printf '10\n9\n2\n33\n' | sort -n | paste -sd' ' -
printf 'b\nA\na\nB\n' | sort -f | paste -sd' ' -
