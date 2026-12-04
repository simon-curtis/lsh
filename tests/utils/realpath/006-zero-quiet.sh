realpath -z . | od -c | head -1 | sed 's/[0-9]\{7\}//' | wc -c
realpath -q nope/x nope2/y
echo "rc=$?"
