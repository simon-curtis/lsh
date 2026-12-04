printf 'abcdefghij\n' > f
cut -c-3 f
cut -c8- f
cut -c3,1,2 f
cut -c2-4,3-6 f
cut -c5-3 f 2>&1
echo "rc=$?"
cut f 2>&1
echo "rc=$?"
