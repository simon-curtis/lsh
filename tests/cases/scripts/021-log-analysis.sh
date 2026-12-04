# summarising a log with grep, sed and counters
cat > app.log <<'EOF'
10:00 INFO start user=ann
10:01 WARN slow ms=120 user=bob
10:02 ERROR fail code=7 user=ann
10:03 INFO ok user=cat
10:04 ERROR fail code=3 user=ann
EOF
for level in INFO WARN ERROR; do echo "$level $(grep -c " $level " app.log)"; done
sed -n 's/.* ERROR .*code=\([0-9]*\).*/\1/p' app.log | sort -n | paste -sd, -
sed 's/.*user=//' app.log | sort | uniq -c | sort -k1,1nr -k2 | head -n 1 | tr -s ' '
sum=0
while read -r _ _ _ kv _; do [[ $kv == ms=* ]] && ((sum+=${kv#ms=})); done < app.log
echo "ms=$sum"
