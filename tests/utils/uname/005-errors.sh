uname extra 2>&1
echo "rc=$?"
uname --bogus 2>/dev/null
echo "rc=$?"
