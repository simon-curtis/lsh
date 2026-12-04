printf '1\n2\n3\n' | xargs -n1 sh -c 'echo $0; test $0 != 2 || exit 255' 2>&1
echo "rc=$?"
