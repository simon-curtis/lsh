printf 'apple\nbanana\nApple pie\ncherry\n' > f
grep apple f
echo "rc=$?"
grep -i apple f
grep -v an f
grep -c a f
grep -n e f
grep zzz f
echo "rc=$?"
