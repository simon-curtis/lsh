timeout 0.2 sleep 5
echo "rc=$?"
timeout 5 sh -c 'exit 3'
echo "rc=$?"
timeout --preserve-status 0.2 sleep 5
echo "rc=$?"
timeout 0 echo zero
echo "rc=$?"
echo piped | timeout 5 cat
timeout 5 printf '%s\n' a b
timeout 1m sh -c 'echo "$PWD" | grep -c .'
