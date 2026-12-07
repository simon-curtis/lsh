echo x | od -t q 2>&1
echo "rc=$?"
echo x | od -A z 2>&1
echo "rc=$?"
od nosuch 2>&1
echo "rc=$?"
