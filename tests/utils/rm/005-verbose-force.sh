mkdir -p d/e
touch d/f d/e/g
rm -rv d | sort
rm -f nofile
echo "rc=$?"
rm nofile
echo "rc=$?"
rm -rf nodir
echo "rc=$?"
