printf '0\n1\n0\n' | xargs -n1 sh -c 'exit $0'
echo "rc=$?"
printf '1\n' | xargs sh -c 'exit 255' 2>&1
echo "rc=$?"
printf '1\n' | xargs nonexistent-cmd-xyz 2>/dev/null
echo "rc=$?"
printf 'x\n' | xargs -n 0 2>&1
echo "rc=$?"
