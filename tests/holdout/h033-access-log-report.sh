# summarise an access log by status and client
cat > access.log <<'EOF'
10.0.0.1 GET /index.html 200 512
10.0.0.2 GET /missing 404 0
10.0.0.1 POST /login 302 64
10.0.0.3 GET /index.html 200 512
10.0.0.1 GET /style.css 200 128
10.0.0.2 GET /missing 404 0
10.0.0.4 GET /boom 500 17
10.0.0.3 GET /index.html 304 0
10.0.0.1 GET /index.html 200 512
EOF

echo "# requests per client"
cut -d' ' -f1 access.log | sort | uniq -c | sort -rn | sed 's/^ *//'
echo "# status codes"
cut -d' ' -f4 access.log | sort | uniq -c | while read -r n code; do
    printf '%s=%d ' "$code" "$n"
done
echo
echo "# errors: $(grep -cE ' [45][0-9]{2} ' access.log)"
total=0 gets=0
while read -r ip method path status bytes; do
    (( total += bytes ))
    [[ $method == GET ]] && (( gets++ ))
done < access.log
echo "bytes=$total gets=$gets"
echo "# top path"
cut -d' ' -f3 access.log | sort | uniq -c | sort -k1,1nr -k2 | head -n 2 | tr -s ' '
echo "# unique paths: $(cut -d' ' -f3 access.log | sort -u | wc -l | tr -d ' ')"
grep -v ' 200 ' access.log | tail -n 3 | cut -d' ' -f3,4
