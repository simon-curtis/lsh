timeout x true 2>&1
echo "rc=$?"
timeout 2>&1
echo "rc=$?"
timeout -s NOPE 1 true 2>&1
echo "rc=$?"
