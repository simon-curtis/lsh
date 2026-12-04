# join two data files on a key using associative arrays
cat > users.tsv <<'EOF'
u1	Ada Lovelace	admin
u2	Alan Turing	dev
u3	Grace Hopper	dev
u4	Edsger Dijkstra	ops
EOF
cat > logins.csv <<'EOF'
u2,mon
u1,mon
u2,tue
u9,tue
u3,wed
u2,wed
EOF

declare -A name role logins
while IFS=$'\t' read -r id full r; do
    name[$id]=$full
    role[$id]=$r
done < users.tsv

while IFS=, read -r id day; do
    if [[ -z ${name[$id]-} ]]; then
        echo "unknown user $id on $day"
        continue
    fi
    logins[$id]+="$day "
done < logins.csv

for id in $(printf '%s\n' "${!name[@]}" | sort); do
    days=(${logins[$id]-})
    printf '%-16s %-5s %d %s\n' "${name[$id]}" "${role[$id]}" "${#days[@]}" "${days[*]}"
done
echo "--- by role"
cut -f3 users.tsv | sort | uniq -c | sort -k1,1nr -k2 | while read -r n r; do
    echo "$r:$n"
done
echo "--- busiest day"
cut -d, -f2 logins.csv | sort | uniq -c | sort -rn | head -n 1 | tr -s ' '
cut -f2 users.tsv | cut -d' ' -f2 | sort | tr '\n' ';'; echo
