env sh -c 'exit 3'
echo "rc=$?"
env -i /nonexistent/cmd 2>/dev/null
echo "rc=$?"
env --badopt 2>/dev/null
echo "rc=$?"
env -C nodir pwd 2>/dev/null
echo "rc=$?"
