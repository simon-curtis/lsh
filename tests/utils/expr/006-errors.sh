expr 1 / 0 2>&1
echo "rc=$?"
expr a + 1 2>&1
echo "rc=$?"
expr 1 + 2>&1
echo "rc=$?"
expr '(' 1 2>&1
echo "rc=$?"
expr 1 2 2>&1
echo "rc=$?"
expr 2>&1
echo "rc=$?"
