printf 'x\n' | tee nodir/f good
echo "rc=$?"
cat good
